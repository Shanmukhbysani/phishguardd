import 'package:serverpod/serverpod.dart';

import '../auth/device_auth.dart';
import '../generated/protocol.dart';
import '../services/ask_service.dart';
import '../services/case_service.dart';

/// Chat messages and follow-up questions. Owner only.
class ChatEndpoint extends Endpoint {
  static const _maxQuestionLength = 500;
  static const _maxQuestionsPerCase = 10;
  static const _maxQuestionsPerMinute = 5;

  /// All messages of a chat, oldest first.
  Future<List<ChatMessage>> messages(
    Session session,
    String token,
    int caseId,
  ) async {
    final user = await requireUser(session, token);
    await CaseService.requireOwnedCase(session, user.id!, caseId);
    return ChatMessage.db.find(
      session,
      where: (t) => t.caseId.equals(caseId) & t.userId.equals(user.id!),
      orderBy: (t) => t.createdAt,
    );
  }

  /// Asks a follow-up question about the verdict. Returns the pending answer.
  Future<ChatMessage> ask(
    Session session,
    String token,
    int caseId,
    String question,
  ) async {
    final user = await requireUser(session, token);
    final c = await CaseService.requireOwnedCase(session, user.id!, caseId);
    final q = question.trim();

    if (c.verdict == null ||
        (c.status != 'final' && c.status != 'needs_review')) {
      throw PhishGuardException(
        message: 'You can ask questions once the check is finished.',
        code: 'not_ready',
      );
    }
    if (q.isEmpty || q.length > _maxQuestionLength) {
      throw PhishGuardException(
        message: 'Please write between 1 and $_maxQuestionLength characters.',
        code: 'invalid_input',
      );
    }
    final inCase = await ChatMessage.db.count(
      session,
      where: (t) => t.caseId.equals(caseId) & t.kind.equals('question'),
    );
    if (inCase >= _maxQuestionsPerCase) {
      throw PhishGuardException(
        message:
            'You reached the limit of $_maxQuestionsPerCase questions for this chat.',
        code: 'limit_reached',
      );
    }
    final since = DateTime.now().toUtc().subtract(const Duration(minutes: 1));
    final recent = await ChatMessage.db.count(
      session,
      where: (t) =>
          t.userId.equals(user.id!) &
          t.kind.equals('question') &
          (t.createdAt > since),
    );
    if (recent >= _maxQuestionsPerMinute) {
      throw PhishGuardException(
        message: 'Too many questions. Please wait a minute.',
        code: 'rate_limited',
      );
    }

    final prior = await ChatMessage.db.find(
      session,
      where: (t) =>
          t.caseId.equals(caseId) &
          (t.kind.equals('question') | t.kind.equals('answer')) &
          t.status.equals('done'),
      orderBy: (t) => t.createdAt.desc(),
      limit: 6,
    );
    final history = [
      for (final m in prior.reversed)
        {'role': m.role == 'user' ? 'user' : 'assistant', 'text': m.text},
    ];

    await CaseService.addMessage(
      session,
      scamCase: c,
      role: 'user',
      kind: 'question',
      text: q,
    );
    final answer = await CaseService.addMessage(
      session,
      scamCase: c,
      role: 'assistant',
      kind: 'answer',
      text: '',
      status: 'pending',
    );
    await CaseService.push(session, caseId);

    AskService.dispatch(
      session.serverpod,
      scamCase: c,
      messageId: answer.id!,
      question: q,
      history: history,
    );
    return answer;
  }
}

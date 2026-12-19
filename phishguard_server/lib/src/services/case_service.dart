import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Shared case/message helpers used by endpoints, mock mode and n8n routes.
class CaseService {
  static const scanTimeout = Duration(seconds: 90);

  static String channel(int caseId) => 'case-$caseId';

  /// Pushes the current case and its messages to `cases.watch` listeners.
  static Future<void> push(Session session, int caseId) async {
    final c = await ScamCase.db.findById(session, caseId);
    if (c == null) return;
    final msgs = await ChatMessage.db.find(
      session,
      where: (t) => t.caseId.equals(caseId),
      orderBy: (t) => t.createdAt,
    );
    await session.messages.postMessage(
      channel(caseId),
      CaseUpdate(scamCase: c, messages: msgs),
    );
  }

  /// Returns the case only if [userId] owns it; otherwise a generic not-found.
  static Future<ScamCase> requireOwnedCase(
    Session session,
    int userId,
    int caseId,
  ) async {
    final c = await ScamCase.db.findById(session, caseId);
    if (c == null || c.userId != userId) {
      throw PhishGuardException(
        message: 'Chat not found.',
        code: 'not_found',
      );
    }
    return expireIfStale(session, c);
  }

  /// A case still `scanning` after 90 seconds becomes `failed`.
  static Future<ScamCase> expireIfStale(Session session, ScamCase c) async {
    if (c.status == 'scanning' &&
        DateTime.now().toUtc().difference(c.createdAt.toUtc()) > scanTimeout) {
      return failCase(session, c.id!, "Couldn't check this, please try again");
    }
    return c;
  }

  static Future<ChatMessage> addMessage(
    Session session, {
    required ScamCase scamCase,
    required String role,
    required String kind,
    required String text,
    String status = 'done',
  }) {
    return ChatMessage.db.insertRow(
      session,
      ChatMessage(
        caseId: scamCase.id!,
        userId: scamCase.userId,
        role: role,
        kind: kind,
        text: text,
        status: status,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Marks a case failed, adds an error message and pushes the update.
  static Future<ScamCase> failCase(
    Session session,
    int caseId,
    String message,
  ) async {
    final c = await ScamCase.db.findById(session, caseId);
    if (c == null) throw StateError('case missing');
    if (c.status != 'scanning') return c;
    final updated = await ScamCase.db.updateRow(
      session,
      c.copyWith(status: 'failed', updatedAt: DateTime.now().toUtc()),
    );
    final pendingInput = await ChatMessage.db.findFirstRow(
      session,
      where: (t) => t.caseId.equals(caseId) & t.kind.equals('scan_input'),
    );
    if (pendingInput != null && pendingInput.status == 'pending') {
      await ChatMessage.db.updateRow(
        session,
        pendingInput.copyWith(status: 'failed', text: 'Message not checked'),
      );
    }
    await addMessage(
      session,
      scamCase: updated,
      role: 'system',
      kind: 'error',
      text: message,
    );
    await push(session, caseId);
    return updated;
  }

  /// Writes a verdict into the case, replaces the scan_input text with the
  /// masked text, adds a verdict message and pushes to listeners.
  static Future<void> applyVerdict(
    Session session,
    ScamCase updated,
    String maskedText,
  ) async {
    final saved = await ScamCase.db.updateRow(
      session,
      updated.copyWith(
        maskedText: maskedText,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    final input = await ChatMessage.db.findFirstRow(
      session,
      where: (t) => t.caseId.equals(saved.id!) & t.kind.equals('scan_input'),
    );
    if (input != null) {
      await ChatMessage.db.updateRow(
        session,
        input.copyWith(text: maskedText, status: 'done'),
      );
    }
    final label = switch (saved.verdict) {
      'scam' => 'Scam',
      'safe' => 'Safe',
      _ => 'Unclear',
    };
    await addMessage(
      session,
      scamCase: saved,
      role: 'system',
      kind: 'verdict',
      text: saved.status == 'needs_review'
          ? 'Under review, ${saved.score ?? 0}/100'
          : '$label, ${saved.score ?? 0}/100',
    );
    await push(session, saved.id!);
  }
}

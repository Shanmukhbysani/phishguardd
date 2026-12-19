import 'package:serverpod/serverpod.dart';

import '../auth/device_auth.dart';
import '../generated/protocol.dart';
import '../services/case_service.dart';

/// Reading cases (chats). Owner only.
class CasesEndpoint extends Endpoint {
  /// The user's cases, newest first. Summary fields only.
  Future<List<ScamCase>> list(Session session, String token) async {
    final user = await requireUser(session, token);
    final rows = await ScamCase.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
      orderBy: (t) => t.createdAt.desc(),
      limit: 100,
    );
    final out = <ScamCase>[];
    for (final c in rows) {
      final fresh = await CaseService.expireIfStale(session, c);
      out.add(
        fresh.copyWith(
          maskedText: fresh.maskedText == null
              ? null
              : _firstLine(fresh.maskedText!),
          reasons: [],
          nextSteps: [],
          actions: [],
          urgentSteps: [],
          breakdown: [],
        ),
      );
    }
    return out;
  }

  static String _firstLine(String s) {
    final line = s.split('\n').first;
    return line.length > 140 ? '${line.substring(0, 140)}…' : line;
  }

  /// Full case. Owner only.
  Future<ScamCase> get(Session session, String token, int caseId) async {
    final user = await requireUser(session, token);
    return CaseService.requireOwnedCase(session, user.id!, caseId);
  }

  /// Live updates: the current state first, then every change. Owner only.
  Stream<CaseUpdate> watch(Session session, String token, int caseId) async* {
    final user = await requireUser(session, token);
    await CaseService.requireOwnedCase(session, user.id!, caseId);

    final stream = session.messages.createStream<CaseUpdate>(
      CaseService.channel(caseId),
    );
    final c = await ScamCase.db.findById(session, caseId);
    final msgs = await ChatMessage.db.find(
      session,
      where: (t) => t.caseId.equals(caseId),
      orderBy: (t) => t.createdAt,
    );
    if (c != null) yield CaseUpdate(scamCase: c, messages: msgs);
    yield* stream;
  }
}

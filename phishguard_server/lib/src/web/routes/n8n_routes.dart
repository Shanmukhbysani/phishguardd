import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../../services/ask_service.dart';
import '../../services/case_service.dart';

/// Salted SHA-256 for UPI IDs and phone numbers (never stored in clear).
String hashIndicator(Session session, String type, String value) {
  final salt = session.passwords['indicatorSalt'] ?? '';
  final normalized = value.trim().toLowerCase();
  return sha256.convert(utf8.encode('$salt:$type:$normalized')).toString();
}

/// Stored form of an indicator: plain lowercase for url/domain, hash otherwise.
String storedIndicator(Session session, String type, String value) =>
    (type == 'upi' || type == 'phone')
    ? hashIndicator(session, type, value)
    : value.trim().toLowerCase();

bool _constantTimeEquals(String a, String b) {
  final x = utf8.encode(a);
  final y = utf8.encode(b);
  var diff = x.length ^ y.length;
  for (var i = 0; i < x.length; i++) {
    diff |= x[i] ^ (i < y.length ? y[i] : 0);
  }
  return diff == 0;
}

List<String> _strings(Object? v) =>
    v is List ? v.whereType<String>().toList() : <String>[];

/// Base class: checks X-PhishGuard-Secret, parses JSON, never logs bodies.
abstract class N8nRoute extends Route {
  N8nRoute() : super(methods: {Method.post}, path: '/');

  Future<(int, Map<String, dynamic>)> handle(
    Session session,
    Map<String, dynamic> body,
  );

  @override
  Future<Result> handleCall(Session session, Request request) async {
    final expected = session.passwords['n8nSecret'] ?? '';
    final given = request.headers['x-phishguard-secret']?.firstOrNull ?? '';
    if (expected.isEmpty || !_constantTimeEquals(given, expected)) {
      return Response.unauthorized(
        body: Body.fromString(
          jsonEncode({'error': 'unauthorized'}),
          mimeType: MimeType.json,
        ),
      );
    }
    try {
      final raw = await request.readAsString();
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) throw const FormatException();
      final (status, out) = await handle(session, decoded);
      return Response(
        status,
        body: Body.fromString(jsonEncode(out), mimeType: MimeType.json),
      );
    } on FormatException {
      return Response.badRequest(
        body: Body.fromString(
          jsonEncode({'error': 'invalid_json'}),
          mimeType: MimeType.json,
        ),
      );
    } catch (e, st) {
      session.log(
        'n8n route error: ${e.runtimeType}',
        level: LogLevel.error,
        stackTrace: st,
      );
      return Response.internalServerError(
        body: Body.fromString(
          jsonEncode({'error': 'server_error'}),
          mimeType: MimeType.json,
        ),
      );
    }
  }
}

int? _caseId(Object? v) => v is int ? v : int.tryParse('$v');

/// POST /n8n/lookup
class N8nLookupRoute extends N8nRoute {
  @override
  Future<(int, Map<String, dynamic>)> handle(
    Session session,
    Map<String, dynamic> body,
  ) async {
    final groups = <String, List<String>>{
      'url': _strings(body['urls']),
      'domain': _strings(body['domains']),
      'upi': _strings(body['upiIds']),
      'phone': _strings(body['phones']),
    };
    final matches = <Map<String, dynamic>>[];
    for (final entry in groups.entries) {
      for (final raw in entry.value.take(100)) {
        if (raw.trim().isEmpty) continue;
        final stored = storedIndicator(session, entry.key, raw);
        final row = await ConfirmedScam.db.findFirstRow(
          session,
          where: (t) =>
              t.indicatorType.equals(entry.key) &
              t.indicatorValue.equals(stored),
        );
        if (row == null) continue;
        await ConfirmedScam.db.updateRow(
          session,
          row.copyWith(
            seenCount: row.seenCount + 1,
            lastSeenAt: DateTime.now().toUtc(),
          ),
        );
        final plain = entry.key == 'url' || entry.key == 'domain';
        matches.add({
          'type': entry.key,
          if (plain) 'value': row.indicatorValue,
          'scamType': row.scamType,
          'verifiedBy': row.verifiedBy,
          'verifiedAt': row.verifiedAt.toUtc().toIso8601String(),
          'seenCount': row.seenCount + 1,
        });
      }
    }
    return (
      200,
      matches.isEmpty
          ? {'matched': false}
          : {'matched': true, 'matches': matches},
    );
  }
}

/// POST /n8n/verdict
class N8nVerdictRoute extends N8nRoute {
  @override
  Future<(int, Map<String, dynamic>)> handle(
    Session session,
    Map<String, dynamic> b,
  ) async {
    final id = _caseId(b['caseId']);
    final c = id == null ? null : await ScamCase.db.findById(session, id);
    if (c == null) return (404, {'error': 'case_not_found'});

    final actions = <ActionLink>[
      for (final a in (b['actions'] as List? ?? const []))
        if (a is Map && a['label'] is String && a['url'] is String)
          ActionLink(label: a['label'] as String, url: a['url'] as String),
    ];
    final breakdown = <CheckResult>[
      for (final r in (b['breakdown'] as List? ?? const []))
        if (r is Map)
          CheckResult(
            check: '${r['check'] ?? ''}',
            label: '${r['label'] ?? ''}',
            status: '${r['status'] ?? 'ok'}',
            points: (r['points'] as num?)?.toInt() ?? 0,
            max: (r['max'] as num?)?.toInt() ?? 0,
            detail: r['detail'] as String?,
          ),
    ];
    final status = b['status'] == 'needs_review' ? 'needs_review' : 'final';
    final updated = c.copyWith(
      status: status,
      urls: _strings(b['urls']),
      domains: _strings(b['domains']),
      upiIds: _strings(b['upiIds']),
      score: (b['score'] as num?)?.toInt(),
      verdict: b['verdict'] as String?,
      scamType: b['scamType'] as String?,
      language: b['language'] as String?,
      reasons: _strings(b['reasons']),
      userReason: b['userReason'] as String?,
      nextSteps: _strings(b['nextSteps']),
      whatHappensNext: b['whatHappensNext'] as String?,
      actions: actions,
      urgentSteps: _strings(b['urgentSteps']),
      breakdown: breakdown,
      checksCompleted: b['checksCompleted'] as String?,
      disagreement: b['disagreement'] == true,
      matchedConfirmed: b['matchedConfirmed'] == true,
      verifiedBy: b['verifiedBy'] as String?,
    );
    await CaseService.applyVerdict(
      session,
      updated,
      (b['maskedText'] as String?) ?? '',
    );
    return (200, {'ok': true});
  }
}

/// POST /n8n/finalize
class N8nFinalizeRoute extends N8nRoute {
  @override
  Future<(int, Map<String, dynamic>)> handle(
    Session session,
    Map<String, dynamic> b,
  ) async {
    final id = _caseId(b['caseId']);
    final c = id == null ? null : await ScamCase.db.findById(session, id);
    if (c == null) return (404, {'error': 'case_not_found'});

    final decision = b['reviewerDecision'] as String?;
    final verifiedBy = b['verifiedBy'] as String?;
    final verifiedAt =
        DateTime.tryParse('${b['verifiedAt']}')?.toUtc() ??
        DateTime.now().toUtc();
    final saved = await ScamCase.db.updateRow(
      session,
      c.copyWith(
        status: b['status'] == 'needs_review' ? 'needs_review' : 'final',
        verdict: (b['verdict'] as String?) ?? c.verdict,
        reviewerDecision: decision,
        verifiedBy: verifiedBy ?? c.verifiedBy,
        published: b['publish'] == true,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    if (b['addToConfirmed'] == true && b['indicators'] is Map) {
      final ind = b['indicators'] as Map;
      final scamType = ind['scamType'] as String?;
      final groups = {
        'url': _strings(ind['urls']),
        'domain': _strings(ind['domains']),
        'upi': _strings(ind['upiIds']),
        'phone': _strings(ind['phones']),
      };
      for (final e in groups.entries) {
        for (final raw in e.value) {
          if (raw.trim().isEmpty) continue;
          final stored = storedIndicator(session, e.key, raw);
          final existing = await ConfirmedScam.db.findFirstRow(
            session,
            where: (t) =>
                t.indicatorType.equals(e.key) & t.indicatorValue.equals(stored),
          );
          if (existing == null) {
            await ConfirmedScam.db.insertRow(
              session,
              ConfirmedScam(
                indicatorType: e.key,
                indicatorValue: stored,
                scamType: scamType,
                verifiedBy: verifiedBy ?? 'REVIEWER',
                verifiedAt: verifiedAt,
                seenCount: 0,
              ),
            );
          } else {
            await ConfirmedScam.db.updateRow(
              session,
              existing.copyWith(
                scamType: scamType ?? existing.scamType,
                verifiedBy: verifiedBy ?? existing.verifiedBy,
                verifiedAt: verifiedAt,
              ),
            );
          }
        }
      }
    }

    final text = switch (decision) {
      'scam' =>
        'Reviewer decision: Scam (verified by ${verifiedBy ?? 'reviewer'})',
      'not_scam' => 'Reviewer decision: Not a scam',
      _ => 'No reviewer decision in time. Please stay careful.',
    };
    await CaseService.addMessage(
      session,
      scamCase: saved,
      role: 'system',
      kind: 'review_update',
      text: text,
    );
    await CaseService.push(session, saved.id!);
    return (200, {'ok': true});
  }
}

/// POST /n8n/answer
class N8nAnswerRoute extends N8nRoute {
  @override
  Future<(int, Map<String, dynamic>)> handle(
    Session session,
    Map<String, dynamic> b,
  ) async {
    final id = _caseId(b['messageId']);
    final m = id == null ? null : await ChatMessage.db.findById(session, id);
    if (m == null || m.kind != 'answer') {
      return (404, {'error': 'message_not_found'});
    }
    final ok = b['status'] != 'failed';
    final text = ok ? '${b['text'] ?? ''}'.trim() : AskService.failedText;
    final failed = !ok || text.isEmpty;
    await AskService.markAnswer(
      session,
      id!,
      failed ? AskService.failedText : text,
      failed ? 'failed' : 'done',
    );
    return (200, {'ok': true});
  }
}

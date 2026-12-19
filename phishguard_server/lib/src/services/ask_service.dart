import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'case_service.dart';
import 'n8n_service.dart';

/// Sends follow-up questions to n8n (or answers in mock mode).
class AskService {
  static const answerTimeout = Duration(seconds: 30);
  static const failedText = "Couldn't answer right now, please try again";

  static Future<void> markAnswer(
    Session s,
    int messageId,
    String text,
    String status,
  ) async {
    final m = await ChatMessage.db.findById(s, messageId);
    if (m == null || m.status != 'pending') return;
    await ChatMessage.db.updateRow(s, m.copyWith(text: text, status: status));
    await CaseService.push(s, m.caseId);
  }

  static void dispatch(
    Serverpod pod, {
    required ScamCase scamCase,
    required int messageId,
    required String question,
    required List<Map<String, String>> history,
  }) {
    Timer(answerTimeout, () async {
      final s = await pod.createSession(enableLogging: false);
      try {
        await markAnswer(s, messageId, failedText, 'failed');
      } finally {
        await s.close();
      }
    });

    unawaited(() async {
      final s = await pod.createSession(enableLogging: false);
      try {
        final askUrl = s.passwords['n8nAskUrl'] ?? '';
        if (N8nService.isMock(s) || askUrl.isEmpty) {
          s.log('PhishGuard: MOCK ask mode is ON', level: LogLevel.warning);
          await Future<void>.delayed(const Duration(seconds: 2));
          final v = scamCase.verdict ?? 'unclear';
          await markAnswer(
            s,
            messageId,
            'This is a demo answer. Our verdict for this message is "$v" '
                '(score ${scamCase.score ?? 0}/100). Do not click any links, do not '
                'share OTPs or passwords, and call 1930 if you lost money.',
            'done',
          );
          return;
        }
        final res = await http
            .post(
              Uri.parse(askUrl),
              headers: {
                'Content-Type': 'application/json',
                'X-PhishGuard-Secret': s.passwords['n8nSecret'] ?? '',
              },
              body: jsonEncode({
                'caseId': '${scamCase.id}',
                'messageId': '$messageId',
                'question': question,
                'verdict': scamCase.verdict,
                'score': scamCase.score,
                'scamType': scamCase.scamType,
                'reasons': scamCase.reasons,
                'maskedText': scamCase.maskedText,
                'language': scamCase.language,
                'history': history,
              }),
            )
            .timeout(answerTimeout);
        if (res.statusCode < 200 || res.statusCode >= 300) {
          throw StateError('n8n ask returned ${res.statusCode}');
        }
      } catch (e) {
        s.log(
          'PhishGuard: n8n ask failed: ${e.runtimeType}',
          level: LogLevel.error,
        );
        try {
          await markAnswer(s, messageId, failedText, 'failed');
        } catch (_) {}
      } finally {
        await s.close();
      }
    }());
  }
}

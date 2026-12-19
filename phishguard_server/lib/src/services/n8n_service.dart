import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'case_service.dart';

/// Sends scans to n8n, or fakes a verdict when `mockN8n` is `true`.
/// Raw text only lives in memory for the duration of the call.
class N8nService {
  static int _mockCounter = 0;

  static bool isMock(Session session) =>
      (session.passwords['mockN8n'] ?? 'true').toLowerCase() == 'true';

  /// Starts the scan in the background. Never blocks the caller.
  static void dispatchScan(
    Serverpod pod, {
    required int caseId,
    required int userId,
    required String source,
    String? text,
    String? pageUrl,
    String? sender,
    List<ScanLink> links = const [],
    String? imageBase64,
    String? imageMime,
  }) {
    // 90-second timeout, independent of n8n behaviour.
    Timer(CaseService.scanTimeout, () async {
      final s = await pod.createSession(enableLogging: false);
      try {
        await CaseService.failCase(
          s,
          caseId,
          "Couldn't check this, please try again",
        );
      } finally {
        await s.close();
      }
    });

    unawaited(() async {
      final s = await pod.createSession(enableLogging: false);
      try {
        if (isMock(s)) {
          s.log('PhishGuard: MOCK n8n mode is ON', level: LogLevel.warning);
          await _mockScan(s, caseId);
          return;
        }
        final url = s.passwords['n8nWebhookUrl'] ?? '';
        final secret = s.passwords['n8nSecret'] ?? '';
        if (url.isEmpty || secret.isEmpty) {
          throw StateError('n8n webhook is not configured');
        }
        final res = await http
            .post(
              Uri.parse(url),
              headers: {
                'Content-Type': 'application/json',
                'X-PhishGuard-Secret': secret,
              },
              body: jsonEncode({
                'caseId': '$caseId',
                'userId': '$userId',
                'source': source,
                'text': text,
                'pageUrl': pageUrl,
                'links': links
                    .map((l) => {'text': l.text, 'href': l.href})
                    .toList(),
                'sender': sender,
                'imageBase64': imageBase64,
                'imageMime': imageMime ?? 'image/png',
              }),
            )
            .timeout(const Duration(seconds: 30));
        if (res.statusCode < 200 || res.statusCode >= 300) {
          throw StateError('n8n returned ${res.statusCode}');
        }
      } catch (e) {
        s.log(
          'PhishGuard: n8n scan call failed: ${e.runtimeType}',
          level: LogLevel.error,
        );
        try {
          await CaseService.failCase(
            s,
            caseId,
            "Couldn't check this, please try again",
          );
        } catch (_) {}
      } finally {
        await s.close();
      }
    }());
  }

  static Future<void> _mockScan(Session s, int caseId) async {
    final kind = _mockCounter++ % 3;
    await Future<void>.delayed(const Duration(seconds: 3));
    final c = await ScamCase.db.findById(s, caseId);
    if (c == null || c.status != 'scanning') return;

    final breakdown = <CheckResult>[
      CheckResult(
        check: 'pattern',
        label: 'Message wording',
        status: 'ok',
        points: 0,
        max: 0,
      ),
      CheckResult(
        check: 'url',
        label: 'Link look-alike check',
        status: 'ok',
        points: 0,
        max: 0,
      ),
      CheckResult(
        check: 'reputation',
        label: 'Known scam list',
        status: 'ok',
        points: 0,
        max: 0,
      ),
      CheckResult(
        check: 'virustotal',
        label: 'VirusTotal',
        status: 'skipped',
        points: 0,
        max: 20,
        detail: 'VirusTotal unavailable',
      ),
      CheckResult(
        check: 'ai',
        label: 'AI review',
        status: 'ok',
        points: 0,
        max: 0,
      ),
    ];
    List<CheckResult> withPoints(List<int> p, List<int> m) => [
      for (var i = 0; i < breakdown.length; i++)
        breakdown[i].status == 'skipped'
            ? breakdown[i]
            : breakdown[i].copyWith(points: p[i], max: m[i]),
    ];

    final now = DateTime.now().toUtc();
    ScamCase v;
    String masked;
    if (kind == 0) {
      masked =
          'Dear Customer, your bank account will be blocked today. Update KYC at https://sbi-kyc-update.example/login or call [PHONE_1].';
      v = c.copyWith(
        status: 'final',
        verdict: 'scam',
        score: 92,
        scamType: 'kyc_bank_update',
        language: 'en',
        urls: ['https://sbi-kyc-update.example/login'],
        domains: ['sbi-kyc-update.example'],
        reasons: [
          'Creates urgency: "blocked today"',
          'Link is not the real bank website',
          'Banks never ask for KYC by message',
        ],
        userReason:
            'This message pretends to be your bank to steal your details.',
        nextSteps: [
          'Do not click the link',
          'Do not call the number in the message',
          'Delete the message',
        ],
        whatHappensNext:
            'Scammers usually try again with new messages. Block the sender.',
        actions: [
          ActionLink(
            label: 'Call 1930 (cyber crime helpline)',
            url: 'tel:1930',
          ),
          ActionLink(
            label: 'Report at cybercrime.gov.in',
            url: 'https://cybercrime.gov.in',
          ),
        ],
        urgentSteps: [
          'Call your bank using the number on your card',
          'Call 1930 immediately if money was sent',
          'Change your passwords',
        ],
        breakdown: withPoints([35, 25, 12, 0, 20], [40, 25, 15, 0, 20]),
        checksCompleted: '4 of 5 checks completed',
        disagreement: false,
        matchedConfirmed: false,
      );
    } else if (kind == 1) {
      masked =
          'Hi, your order #12345 has shipped. Track it at https://shop.example/track. Thanks!';
      v = c.copyWith(
        status: 'final',
        verdict: 'safe',
        score: 8,
        scamType: null,
        language: 'en',
        urls: ['https://shop.example/track'],
        domains: ['shop.example'],
        reasons: [
          'No urgency or threats',
          'No request for money or personal details',
        ],
        userReason: 'This looks like a normal delivery update.',
        nextSteps: ['Still, only open links in apps you trust'],
        whatHappensNext: 'No action is needed.',
        actions: [],
        urgentSteps: ['Call 1930 if you lost money'],
        breakdown: withPoints([2, 3, 0, 0, 3], [40, 25, 15, 0, 20]),
        checksCompleted: '4 of 5 checks completed',
        disagreement: false,
        matchedConfirmed: false,
      );
    } else {
      masked =
          'Congratulations! You won a prize. Claim at https://prize-claim.example using UPI [UPI_1].';
      v = c.copyWith(
        status: 'needs_review',
        verdict: 'unclear',
        score: 55,
        scamType: 'prize_lottery',
        language: 'en',
        urls: ['https://prize-claim.example'],
        domains: ['prize-claim.example'],
        reasons: [
          'Promises a prize you did not enter for',
          'Asks for payment details',
        ],
        userReason: 'We are not sure. A reviewer is checking this message.',
        nextSteps: ['Do not click links or pay yet', 'Wait for the reviewer'],
        whatHappensNext:
            'A reviewer will decide shortly and this chat will update.',
        actions: [
          ActionLink(
            label: 'Call 1930 (cyber crime helpline)',
            url: 'tel:1930',
          ),
        ],
        urgentSteps: [
          'Call 1930 if you already paid',
          'Tell your bank to block the payment',
        ],
        breakdown: withPoints([20, 15, 5, 0, 15], [40, 25, 15, 0, 20]),
        checksCompleted: '4 of 5 checks completed',
        disagreement: true,
        matchedConfirmed: false,
      );
    }
    await CaseService.applyVerdict(s, v.copyWith(updatedAt: now), masked);

    if (kind == 2) {
      await Future<void>.delayed(const Duration(seconds: 10));
      final cur = await ScamCase.db.findById(s, caseId);
      if (cur == null || cur.status != 'needs_review') return;
      final done = await ScamCase.db.updateRow(
        s,
        cur.copyWith(
          status: 'final',
          verdict: 'scam',
          reviewerDecision: 'scam',
          verifiedBy: 'DEMO-CYBERCELL',
          published: true,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
      await CaseService.addMessage(
        s,
        scamCase: done,
        role: 'system',
        kind: 'review_update',
        text: 'Reviewer decision: Scam (verified by DEMO-CYBERCELL)',
      );
      await CaseService.push(s, caseId);
    }
  }
}

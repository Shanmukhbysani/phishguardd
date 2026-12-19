import 'package:serverpod/serverpod.dart';

import '../auth/device_auth.dart';
import '../generated/protocol.dart';

/// Adds 3 synthetic, published community-feed cases (made-up text, `.example`
/// domains). Runs only when `seedDemoData` is `true` and no published case
/// exists yet, so it is safe to leave on.
Future<void> seedDemoData(Serverpod pod) async {
  final session = await pod.createSession(enableLogging: false);
  try {
    if ((session.passwords['seedDemoData'] ?? 'false') != 'true') return;
    final existing = await ScamCase.db.count(
      session,
      where: (t) => t.published.equals(true),
    );
    if (existing > 0) return;

    // Demo owner. Its token is random and thrown away, so nobody can log in.
    final owner = await AppUser.db.insertRow(
      session,
      AppUser(
        tokenHash: hashToken(generateToken()),
        pairingCode: generatePairingCode(),
        createdAt: DateTime.now().toUtc(),
      ),
    );

    final samples = <(String, String, List<String>, int)>[
      (
        'kyc_bank_update',
        'Dear Customer, your bank account will be blocked today. Update KYC at https://sbi-kyc-update.example/login',
        [
          'Creates urgency: "blocked today"',
          'Link is not the real bank website',
        ],
        3,
      ),
      (
        'prize_lottery',
        'Congratulations! You won a prize. Pay a small fee to [UPI_1] to claim it at https://prize-claim.example',
        [
          'Promises a prize you did not enter for',
          'Asks for a fee to claim it',
        ],
        26,
      ),
      (
        'delivery_fee',
        'Your parcel is held. Pay Rs 25 at https://parcel-fee.example/pay to release it.',
        ['Unexpected delivery fee', 'Payment link on an unknown website'],
        50,
      ),
    ];

    final now = DateTime.now().toUtc();
    for (final (type, text, reasons, hoursAgo) in samples) {
      final when = now.subtract(Duration(hours: hoursAgo));
      await ScamCase.db.insertRow(
        session,
        ScamCase(
          userId: owner.id!,
          source: 'web',
          inputType: 'text',
          status: 'final',
          maskedText: text,
          urls: [],
          domains: [],
          upiIds: [],
          score: 90,
          verdict: 'scam',
          scamType: type,
          language: 'en',
          reasons: reasons,
          nextSteps: [],
          actions: [],
          urgentSteps: [],
          breakdown: [],
          disagreement: false,
          matchedConfirmed: false,
          verifiedBy: 'DEMO-CYBERCELL',
          reviewerDecision: 'scam',
          published: true,
          createdAt: when,
          updatedAt: when,
        ),
      );
    }
    session.log(
      'PhishGuard: seeded 3 demo feed cases',
      level: LogLevel.warning,
    );
  } finally {
    await session.close();
  }
}

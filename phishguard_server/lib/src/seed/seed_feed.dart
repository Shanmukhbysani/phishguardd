import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Owner id of seeded demo cases. No AppUser has id 0, so nobody can open them.
const _seedUserId = 0;

/// Adds 3 synthetic, reviewer-approved cases to the community feed.
/// Only runs in development and only once (it skips itself if seeded cases already exist).
/// Made-up text and `.example` domains only.
Future<void> seedDemoFeed(Session session) async {
  final existing = await ScamCase.db.count(
    session,
    where: (t) => t.userId.equals(_seedUserId),
  );
  if (existing > 0) return;

  final now = DateTime.now().toUtc();
  final samples = <({String type, String text, List<String> reasons, int mins})>[
    (
      type: 'kyc_bank_update',
      text:
          'Dear Customer, your bank account will be blocked today. Update KYC at https://demo-bank-kyc.example/login',
      reasons: ['Creates false urgency', 'Link is not the real bank website'],
      mins: 5,
    ),
    (
      type: 'prize_lottery',
      text:
          'Congratulations! You won a prize. Pay a small fee to claim it at https://demo-prize-claim.example',
      reasons: ['Prize you never entered for', 'Asks for a fee to claim'],
      mins: 90,
    ),
    (
      type: 'parcel_delivery',
      text:
          'Your parcel is held. Pay the customs fee at https://demo-parcel-fee.example to release it.',
      reasons: ['Unexpected fee request', 'Look-alike delivery website'],
      mins: 600,
    ),
  ];

  for (final s in samples) {
    final at = now.subtract(Duration(minutes: s.mins));
    await ScamCase.db.insertRow(
      session,
      ScamCase(
        userId: _seedUserId,
        source: 'web',
        inputType: 'text',
        status: 'final',
        maskedText: s.text,
        urls: [],
        domains: [],
        upiIds: [],
        verdict: 'scam',
        score: 90,
        scamType: s.type,
        language: 'en',
        reasons: s.reasons,
        nextSteps: [],
        actions: [],
        urgentSteps: [],
        breakdown: [],
        disagreement: false,
        matchedConfirmed: false,
        verifiedBy: 'DEMO-CYBERCELL',
        reviewerDecision: 'scam',
        published: true,
        createdAt: at,
        updatedAt: at,
      ),
    );
  }
  session.log('PhishGuard: seeded 3 demo feed cases');
}

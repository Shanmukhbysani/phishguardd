import 'package:serverpod/serverpod.dart';

import '../auth/device_auth.dart';
import '../generated/protocol.dart';

/// Anonymous device accounts and extension pairing.
class AccountEndpoint extends Endpoint {
  // Simple in-memory limiter for wrong pairing codes (per server instance).
  static final List<DateTime> _pairFailures = [];
  static const _maxPairFailuresPerMinute = 10;

  /// Creates an anonymous account. The token is returned once; only its hash
  /// is stored.
  Future<AccountCredentials> createAnonymous(Session session) async {
    final token = generateToken();
    final tokenHash = hashToken(token);

    for (var attempt = 0; attempt < 5; attempt++) {
      final code = generatePairingCode();
      final taken = await AppUser.db.findFirstRow(
        session,
        where: (t) => t.pairingCode.equals(code),
      );
      if (taken != null) continue;
      await AppUser.db.insertRow(
        session,
        AppUser(
          tokenHash: tokenHash,
          pairingCode: code,
          createdAt: DateTime.now().toUtc(),
        ),
      );
      return AccountCredentials(token: token, pairingCode: code);
    }
    throw PhishGuardException(
      message: 'Could not create an account, please try again.',
      code: 'try_again',
    );
  }

  /// Returns the pairing code of the signed-in user (for the Settings screen).
  Future<String> myPairingCode(Session session, String token) async {
    final user = await requireUser(session, token);
    return user.pairingCode;
  }

  /// Links a Chrome extension to the user owning [pairingCode] and returns a
  /// new token for it. Wrong codes are rate-limited.
  Future<AccountCredentials> pairExtension(
    Session session,
    String pairingCode,
  ) async {
    final now = DateTime.now();
    _pairFailures.removeWhere(
      (t) => now.difference(t) > const Duration(minutes: 1),
    );
    if (_pairFailures.length >= _maxPairFailuresPerMinute) {
      throw PhishGuardException(
        message: 'Too many attempts. Please wait a minute.',
        code: 'rate_limited',
      );
    }

    final code = pairingCode.trim().toUpperCase();
    final user = code.length == 6
        ? await AppUser.db.findFirstRow(
            session,
            where: (t) => t.pairingCode.equals(code),
          )
        : null;
    if (user == null) {
      _pairFailures.add(now);
      throw PhishGuardException(
        message: 'That code is not valid.',
        code: 'invalid_code',
      );
    }

    final token = generateToken();
    await DeviceToken.db.insertRow(
      session,
      DeviceToken(
        userId: user.id!,
        tokenHash: hashToken(token),
        kind: 'extension',
        createdAt: DateTime.now().toUtc(),
      ),
    );
    return AccountCredentials(token: token);
  }

  /// Deletes the user's messages, cases, extension tokens and account.
  Future<void> deleteMyData(Session session, String token) async {
    final user = await requireUser(session, token);
    final userId = user.id!;
    await session.db.transaction((tx) async {
      await ChatMessage.db.deleteWhere(
        session,
        where: (t) => t.userId.equals(userId),
        transaction: tx,
      );
      await ScamCase.db.deleteWhere(
        session,
        where: (t) => t.userId.equals(userId),
        transaction: tx,
      );
      await DeviceToken.db.deleteWhere(
        session,
        where: (t) => t.userId.equals(userId),
        transaction: tx,
      );
      await AppUser.db.deleteRow(session, user, transaction: tx);
    });
  }
}

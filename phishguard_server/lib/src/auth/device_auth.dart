import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Characters for pairing codes: uppercase letters and digits without 0/O/1/I.
const _pairingAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

final _secureRandom = Random.secure();

/// SHA-256 hex digest of a device token. Tokens themselves are never stored.
String hashToken(String token) => sha256.convert(utf8.encode(token)).toString();

/// Creates a random 32-byte token, URL-safe base64 encoded.
String generateToken() {
  final bytes = List<int>.generate(32, (_) => _secureRandom.nextInt(256));
  return base64UrlEncode(bytes).replaceAll('=', '');
}

/// Creates a 6-character pairing code.
String generatePairingCode() => List.generate(
  6,
  (_) => _pairingAlphabet[_secureRandom.nextInt(_pairingAlphabet.length)],
).join();

/// Shared authorization helper. Resolves a device token to its [AppUser].
///
/// Throws [PhishGuardException] with code `unauthorized` when the token is
/// missing or invalid. The token is never logged or put in the message.
Future<AppUser> requireUser(Session session, String token) async {
  if (token.isEmpty || token.length > 128) {
    throw PhishGuardException(
      message: 'Please restart the app and try again.',
      code: 'unauthorized',
    );
  }
  final hash = hashToken(token);

  final user = await AppUser.db.findFirstRow(
    session,
    where: (t) => t.tokenHash.equals(hash),
  );
  if (user != null) return user;

  final device = await DeviceToken.db.findFirstRow(
    session,
    where: (t) => t.tokenHash.equals(hash),
  );
  if (device != null) {
    final owner = await AppUser.db.findById(session, device.userId);
    if (owner != null) return owner;
  }

  throw PhishGuardException(
    message: 'Please restart the app and try again.',
    code: 'unauthorized',
  );
}

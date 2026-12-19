import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phishguard_client/phishguard_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../client.dart';
import '../core/app_config.dart';

/// Anonymous device token. Created silently on first launch and kept locally.
final tokenProvider = FutureProvider<String>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  final saved = prefs.getString(kTokenKey);
  if (saved != null && saved.isNotEmpty) return saved;
  final creds = await client.account.createAnonymous();
  await prefs.setString(kTokenKey, creds.token);
  return creds.token;
});

/// The user's chats, newest first.
final casesProvider = FutureProvider.autoDispose<List<ScamCase>>((ref) async {
  final token = await ref.watch(tokenProvider.future);
  return client.cases.list(token);
});

/// Live updates for one chat (case + messages).
final caseUpdateProvider = StreamProvider.autoDispose.family<CaseUpdate, int>((
  ref,
  caseId,
) async* {
  final token = await ref.watch(tokenProvider.future);
  yield* client.cases.watch(token, caseId);
});

/// Pairing code for the Chrome extension.
final pairingCodeProvider = FutureProvider.autoDispose<String>((ref) async {
  final token = await ref.watch(tokenProvider.future);
  return client.account.myPairingCode(token);
});

/// Turns any error into a short, friendly sentence.
String friendlyError(Object e) {
  if (e is PhishGuardException) return e.message;
  return "Couldn't reach the server. Please check your connection and try again.";
}

/// Public community feed (no login needed).
final feedProvider = FutureProvider.autoDispose<TrendingFeed>((ref) async {
  return client.feed.trending();
});

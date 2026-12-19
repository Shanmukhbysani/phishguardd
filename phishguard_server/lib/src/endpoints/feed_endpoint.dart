import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Public community feed. No login; never returns user ids or personal data.
class FeedEndpoint extends Endpoint {
  Future<TrendingFeed> trending(Session session) async {
    final since = DateTime.now().toUtc().subtract(const Duration(days: 7));
    final rows = await ScamCase.db.find(
      session,
      where: (t) => t.published.equals(true) & (t.createdAt > since),
      orderBy: (t) => t.createdAt.desc(),
      limit: 200,
    );
    final counts = <String, int>{};
    for (final c in rows) {
      final k = c.scamType ?? 'other';
      counts[k] = (counts[k] ?? 0) + 1;
    }
    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return TrendingFeed(
      counts: [
        for (final e in sorted) ScamTypeCount(scamType: e.key, count: e.value),
      ],
      items: [
        for (final c in rows.take(20))
          TrendingItem(
            scamType: c.scamType,
            snippet: _snippet(c.maskedText ?? ''),
            reasons: c.reasons.take(3).toList(),
            createdAt: c.createdAt,
          ),
      ],
    );
  }

  static String _snippet(String s) {
    // Drop link query strings (may carry personal parameters) and shorten.
    final cleaned = s.replaceAllMapped(
      RegExp(r'(https?://[^\s?#]+)[^\s]*'),
      (m) => m.group(1)!,
    );
    return cleaned.length > 140 ? '${cleaned.substring(0, 140)}…' : cleaned;
  }
}

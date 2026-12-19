import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/providers.dart';
import '../../widgets/common.dart';
import '../chats/chats_screen.dart' show relativeTime;

class FeedScreen extends ConsumerWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feed = ref.watch(feedProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Trending scams this week')),
      body: CenteredBody(
        child: feed.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => ErrorRetry(
            message: friendlyError(e),
            onRetry: () => ref.invalidate(feedProvider),
          ),
          data: (f) {
            if (f.counts.isEmpty && f.items.isEmpty) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'No scams reported this week yet.',
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }
            final maxCount = f.counts.fold<int>(
              1,
              (m, c) => c.count > m ? c.count : m,
            );
            return RefreshIndicator(
              onRefresh: () async => ref.invalidate(feedProvider),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  for (final c in f.counts)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(c.scamType.replaceAll('_', ' ')),
                              ),
                              Text('${c.count}'),
                            ],
                          ),
                          const SizedBox(height: 4),
                          LinearProgressIndicator(
                            value: c.count / maxCount,
                            minHeight: 10,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 16),
                  Text(
                    'Recent verified examples',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  for (final i in f.items)
                    Card(
                      margin: const EdgeInsets.only(top: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${(i.scamType ?? 'other').replaceAll('_', ' ')} · ${relativeTime(i.createdAt)}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(height: 4),
                            Text(i.snippet),
                            for (final r in i.reasons)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text('•  $r'),
                              ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

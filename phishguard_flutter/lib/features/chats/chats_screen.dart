import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/app_config.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

String relativeTime(DateTime t) {
  final d = DateTime.now().toUtc().difference(t.toUtc());
  if (d.inSeconds < 60) return 'just now';
  if (d.inMinutes < 60) return '${d.inMinutes} min ago';
  if (d.inHours < 24) return '${d.inHours} h ago';
  return DateFormat.yMMMd().format(t.toLocal());
}

class ChatsScreen extends ConsumerWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cases = ref.watch(casesProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text(kAppName),
        actions: [
          IconButton(
            tooltip: 'Community feed',
            icon: const Icon(Icons.groups),
            onPressed: () => context.push('/feed'),
          ),
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/scan'),
        icon: const Icon(Icons.add),
        label: const Text('Check a message'),
      ),
      body: CenteredBody(
        child: cases.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => ErrorRetry(
            message: friendlyError(e),
            onRetry: () {
              ref.invalidate(tokenProvider);
              ref.invalidate(casesProvider);
            },
          ),
          data: (list) {
            if (list.isEmpty) return const _EmptyState();
            return RefreshIndicator(
              onRefresh: () async => ref.invalidate(casesProvider),
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 96),
                itemCount: list.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, i) {
                  final c = list[i];
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                      minVerticalPadding: 14,
                      onTap: () async {
                        await context.push('/chat/${c.id}');
                        ref.invalidate(casesProvider);
                      },
                      title: Row(
                        children: [
                          VerdictChip(verdict: c.verdict, status: c.status),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              c.scamType?.replaceAll('_', ' ') ?? '',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            relativeTime(c.createdAt),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          c.maskedText ??
                              (c.status == 'failed'
                                  ? "Couldn't check this"
                                  : 'Checking…'),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.shield_outlined, size: 64),
          const SizedBox(height: 12),
          Text(
            'Got a suspicious message?',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          const Text(
            'Paste it here or upload a screenshot. We will tell you if it looks '
            'like a scam, and what to do next.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                'Example: "Your bank account will be blocked today. '
                'Update KYC at http://bank-kyc.example"',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

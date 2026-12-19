import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:phishguard_client/phishguard_client.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../providers/providers.dart';
import '../../widgets/common.dart';
import '../chats/chats_screen.dart' show relativeTime;
import 'question_box.dart';

class ChatScreen extends ConsumerWidget {
  const ChatScreen({super.key, required this.caseId});
  final int caseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final update = ref.watch(caseUpdateProvider(caseId));
    return Scaffold(
      appBar: AppBar(title: const Text('Result')),
      body: CenteredBody(
        child: update.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => ErrorRetry(
            message: friendlyError(e),
            onRetry: () => ref.invalidate(caseUpdateProvider(caseId)),
          ),
          data: (u) {
            final c = u.scamCase;
            final canAsk =
                c.verdict != null &&
                (c.status == 'final' || c.status == 'needs_review');
            return Column(
              children: [
                Expanded(
                  child: _ChatBody(
                    update: u,
                    onRetry: () => ref.invalidate(caseUpdateProvider(caseId)),
                  ),
                ),
                if (canAsk) QuestionBox(caseId: caseId),
              ],
            );
          },
        ),
      ),
    );
  }
}

Future<void> _open(String url) async {
  final uri = Uri.tryParse(url);
  if (uri == null) return;
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}

class _ChatBody extends StatelessWidget {
  const _ChatBody({required this.update, required this.onRetry});
  final CaseUpdate update;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final c = update.scamCase;
    final hasVerdict =
        c.verdict != null &&
        (c.status == 'final' || c.status == 'needs_review');
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (final m in update.messages.where((m) => m.kind != 'verdict'))
          _Bubble(message: m),
        if (c.status == 'needs_review')
          _ReviewBanner(disagreement: c.disagreement),
        if (c.status == 'failed')
          Card(
            color: Theme.of(context).colorScheme.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text("Couldn't check this, please try again"),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: () => context.go('/scan'),
                    child: const Text('Try again'),
                  ),
                ],
              ),
            ),
          ),
        if (hasVerdict) _VerdictCard(c: c),
        if (hasVerdict && c.breakdown.isNotEmpty)
          _Breakdown(items: c.breakdown),
        if (hasVerdict) _WhatToDo(c: c),
      ],
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.message});
  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final mine = message.role == 'user';
    final scheme = Theme.of(context).colorScheme;
    final pending = message.status == 'pending';
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(12),
        constraints: const BoxConstraints(maxWidth: 520),
        decoration: BoxDecoration(
          color: mine
              ? scheme.primaryContainer
              : scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (pending && message.kind == 'answer')
              const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox.square(
                    dimension: 14,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  SizedBox(width: 8),
                  Text('Typing…'),
                ],
              )
            else if (message.status == 'failed' && message.kind == 'answer')
              Text(
                "Couldn't answer right now, please try again",
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              )
            else if (pending)
              const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox.square(
                    dimension: 14,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  SizedBox(width: 8),
                  Text('Scanning…'),
                ],
              )
            else
              Text(message.text),
            const SizedBox(height: 4),
            Text(
              relativeTime(message.createdAt),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewBanner extends StatelessWidget {
  const _ReviewBanner({required this.disagreement});
  final bool disagreement;
  @override
  Widget build(BuildContext context) => Card(
    color: Colors.amber.shade100,
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Under review: a reviewer is checking this. Don\'t click links or pay yet.',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          if (disagreement)
            const Padding(
              padding: EdgeInsets.only(top: 6),
              child: Text(
                'Our checks disagreed, so a human is double-checking.',
                style: TextStyle(color: Colors.black87),
              ),
            ),
        ],
      ),
    ),
  );
}

class _VerdictCard extends StatelessWidget {
  const _VerdictCard({required this.c});
  final ScamCase c;
  @override
  Widget build(BuildContext context) {
    final s = verdictStyle(c.verdict, c.status);
    final score = (c.score ?? 0).clamp(0, 100);
    return Card(
      margin: const EdgeInsets.only(top: 12),
      shape: RoundedRectangleBorder(
        side: BorderSide(color: s.color, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(s.icon, color: s.color, size: 32),
                const SizedBox(width: 8),
                Text(
                  s.label,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: s.color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text(
                  '$score / 100',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: score / 100,
              minHeight: 10,
              color: s.color,
              borderRadius: BorderRadius.circular(6),
            ),
            if (c.matchedConfirmed && c.verifiedBy != null) ...[
              const SizedBox(height: 10),
              Chip(
                avatar: const Icon(Icons.verified, size: 18),
                label: Text('Verified as scam by ${c.verifiedBy}'),
              ),
            ],
            if (c.userReason != null) ...[
              const SizedBox(height: 12),
              Text(c.userReason!, style: Theme.of(context).textTheme.bodyLarge),
            ],
            for (final r in c.reasons.take(4))
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('•  '),
                    Expanded(child: Text(r)),
                  ],
                ),
              ),
            if (c.checksCompleted != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  c.checksCompleted!,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Breakdown extends StatelessWidget {
  const _Breakdown({required this.items});
  final List<CheckResult> items;
  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(top: 12),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Score breakdown',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          for (final r in items) _CheckRow(r: r),
        ],
      ),
    ),
  );
}

class _CheckRow extends StatelessWidget {
  const _CheckRow({required this.r});
  final CheckResult r;
  @override
  Widget build(BuildContext context) {
    final skipped = r.status != 'ok';
    final grey = Theme.of(context).disabledColor;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  r.label,
                  style: skipped ? TextStyle(color: grey) : null,
                ),
              ),
              Text(
                skipped
                    ? (r.status == 'skipped' ? 'Skipped' : 'Not applicable')
                    : '${r.points}/${r.max}',
                style: TextStyle(color: skipped ? grey : null),
              ),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: skipped || r.max == 0 ? 0 : (r.points / r.max).clamp(0, 1),
            minHeight: 6,
            borderRadius: BorderRadius.circular(4),
          ),
          if (skipped && r.detail != null)
            Text(r.detail!, style: TextStyle(color: grey, fontSize: 12)),
        ],
      ),
    );
  }
}

class _WhatToDo extends StatelessWidget {
  const _WhatToDo({required this.c});
  final ScamCase c;
  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(top: 12, bottom: 24),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('What to do', style: Theme.of(context).textTheme.titleMedium),
          for (final s in c.nextSteps)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle_outline, size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(s)),
                ],
              ),
            ),
          if (c.whatHappensNext != null)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                c.whatHappensNext!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).hintColor,
                ),
              ),
            ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final a in c.actions)
                OutlinedButton(
                  onPressed: () => _open(a.url),
                  child: Text(a.label),
                ),
            ],
          ),
          const SizedBox(height: 12),
          FilledButton.tonalIcon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
            ),
            icon: const Icon(Icons.warning_amber),
            label: const Text('I already paid / I shared my OTP'),
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              builder: (_) => _UrgentSheet(steps: c.urgentSteps),
            ),
          ),
        ],
      ),
    ),
  );
}

class _UrgentSheet extends StatelessWidget {
  const _UrgentSheet({required this.steps});
  final List<String> steps;
  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Act now', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          for (var i = 0; i < steps.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text('${i + 1}. ${steps[i]}'),
            ),
          const SizedBox(height: 16),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(60),
              backgroundColor: Colors.red.shade700,
            ),
            onPressed: () => _open('tel:1930'),
            icon: const Icon(Icons.call),
            label: const Text('Call 1930', style: TextStyle(fontSize: 20)),
          ),
        ],
      ),
    ),
  );
}

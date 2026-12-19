import 'package:flutter/material.dart';

/// Colour + icon + text label for a verdict (never colour alone).
({Color color, IconData icon, String label}) verdictStyle(
  String? verdict,
  String status,
) {
  if (status == 'scanning') {
    return (
      color: Colors.blueGrey,
      icon: Icons.hourglass_top,
      label: 'Checking',
    );
  }
  if (status == 'failed') {
    return (color: Colors.grey, icon: Icons.error_outline, label: 'Failed');
  }
  if (status == 'needs_review') {
    return (
      color: Colors.amber.shade800,
      icon: Icons.rate_review,
      label: 'Under review',
    );
  }
  switch (verdict) {
    case 'scam':
      return (color: Colors.red.shade700, icon: Icons.dangerous, label: 'Scam');
    case 'safe':
      return (
        color: Colors.green.shade700,
        icon: Icons.verified,
        label: 'Safe',
      );
    default:
      return (
        color: Colors.amber.shade800,
        icon: Icons.help_outline,
        label: 'Unclear',
      );
  }
}

class VerdictChip extends StatelessWidget {
  const VerdictChip({super.key, required this.verdict, required this.status});
  final String? verdict;
  final String status;

  @override
  Widget build(BuildContext context) {
    final s = verdictStyle(verdict, status);
    return Chip(
      avatar: Icon(s.icon, size: 18, color: s.color),
      label: Text(
        s.label,
        style: TextStyle(color: s.color, fontWeight: FontWeight.bold),
      ),
      side: BorderSide(color: s.color),
      backgroundColor: s.color.withValues(alpha: 0.1),
    );
  }
}

/// Error + retry, used on every async screen.
class ErrorRetry extends StatelessWidget {
  const ErrorRetry({super.key, required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.cloud_off, size: 48),
          const SizedBox(height: 12),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('Try again'),
          ),
        ],
      ),
    ),
  );
}

/// Keeps content readable on wide web screens.
class CenteredBody extends StatelessWidget {
  const CenteredBody({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 720),
      child: child,
    ),
  );
}

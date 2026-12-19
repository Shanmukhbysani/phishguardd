import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../client.dart';
import '../../providers/providers.dart';

/// Suggested chips + free-text box for follow-up questions about a verdict.
class QuestionBox extends ConsumerStatefulWidget {
  const QuestionBox({super.key, required this.caseId});
  final int caseId;

  @override
  ConsumerState<QuestionBox> createState() => _QuestionBoxState();
}

class _QuestionBoxState extends ConsumerState<QuestionBox> {
  final _ctrl = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _send(String q) async {
    final text = q.trim();
    if (text.isEmpty || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final token = await ref.read(tokenProvider.future);
      await client.chat.ask(token, widget.caseId, text);
      _ctrl.clear();
    } catch (e) {
      if (mounted) setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 8,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                children: [
                  for (final s in const [
                    'Why is this a scam?',
                    'What if I already clicked?',
                  ])
                    ActionChip(label: Text(s), onPressed: () => _send(s)),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _ctrl,
                      maxLength: 500,
                      onSubmitted: _send,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Ask about this message',
                        helperText: 'Do not type passwords or OTPs.',
                        counterText: '',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    tooltip: 'Send',
                    onPressed: _busy ? null : () => _send(_ctrl.text),
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

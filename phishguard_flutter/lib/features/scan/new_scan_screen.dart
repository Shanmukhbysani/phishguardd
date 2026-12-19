import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../client.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

class NewScanScreen extends ConsumerStatefulWidget {
  const NewScanScreen({super.key});
  @override
  ConsumerState<NewScanScreen> createState() => _NewScanScreenState();
}

class _NewScanScreenState extends ConsumerState<NewScanScreen> {
  final _text = TextEditingController();
  Uint8List? _image;
  String? _imageName;
  String _mime = 'image/png';
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    final f = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['png', 'jpg', 'jpeg'],
    );
    if (f == null) return;
    final bytes = await f.readAsBytes();
    if (bytes.lengthInBytes > 4 * 1024 * 1024) {
      setState(() => _error = 'The image must be smaller than 4 MB.');
      return;
    }
    setState(() {
      _image = bytes;
      _imageName = f.name;
      _mime = f.name.toLowerCase().endsWith('png') ? 'image/png' : 'image/jpeg';
      _error = null;
    });
  }

  Future<void> _submit(bool isText) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final token = await ref.read(tokenProvider.future);
      final id = isText
          ? await client.scan.submitText(token, _text.text, 'web')
          : await client.scan.submitImage(
              token,
              ByteData.sublistView(_image!),
              _mime,
            );
      if (!mounted) return;
      context.go('/chat/$id');
    } catch (e) {
      setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Check a message'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Paste text'),
              Tab(text: 'Upload screenshot'),
            ],
          ),
        ),
        body: CenteredBody(
          child: TabBarView(
            children: [
              ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const _Note(),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _text,
                    minLines: 6,
                    maxLines: 12,
                    maxLength: 8000,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Paste the message here',
                    ),
                  ),
                  if (_error != null) _ErrorText(_error!),
                  const SizedBox(height: 8),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                    onPressed: _busy || _text.text.trim().isEmpty
                        ? null
                        : () => _submit(true),
                    child: _busy
                        ? const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Check this message'),
                  ),
                ],
              ),
              ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const _Note(),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                    onPressed: _busy ? null : _pick,
                    icon: const Icon(Icons.image),
                    label: Text(
                      _imageName ?? 'Choose a PNG or JPEG (max 4 MB)',
                    ),
                  ),
                  if (_image != null) ...[
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.memory(
                        _image!,
                        height: 240,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                  if (_error != null) _ErrorText(_error!),
                  const SizedBox(height: 12),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                    onPressed: _busy || _image == null
                        ? null
                        : () => _submit(false),
                    child: const Text('Check this screenshot'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note();
  @override
  Widget build(BuildContext context) => const Row(
    children: [
      Icon(Icons.lock_outline, size: 18),
      SizedBox(width: 8),
      Expanded(child: Text('Never paste your passwords or OTPs.')),
    ],
  );
}

class _ErrorText extends StatelessWidget {
  const _ErrorText(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 8),
    child: Text(
      text,
      style: TextStyle(color: Theme.of(context).colorScheme.error),
    ),
  );
}

import 'dart:convert';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../auth/device_auth.dart';
import '../generated/protocol.dart';
import '../services/case_service.dart';
import '../services/n8n_service.dart';

/// Starts scans. Raw text and images are forwarded to n8n and never stored.
class ScanEndpoint extends Endpoint {
  static const _maxText = 8000;
  static const _maxLinks = 50;
  static const _maxImageBytes = 4 * 1024 * 1024;
  static const _maxScansPerMinute = 5;

  Future<void> _checkRateLimit(Session session, int userId) async {
    final since = DateTime.now().toUtc().subtract(const Duration(minutes: 1));
    final count = await ScamCase.db.count(
      session,
      where: (t) => t.userId.equals(userId) & (t.createdAt > since),
    );
    if (count >= _maxScansPerMinute) {
      throw PhishGuardException(
        message: 'Too many checks. Please wait a minute.',
        code: 'rate_limited',
      );
    }
  }

  Future<ScamCase> _createCase(
    Session session,
    AppUser user,
    String source,
    String inputType,
  ) async {
    final now = DateTime.now().toUtc();
    final c = await ScamCase.db.insertRow(
      session,
      ScamCase(
        userId: user.id!,
        source: source,
        inputType: inputType,
        status: 'scanning',
        urls: [],
        domains: [],
        upiIds: [],
        reasons: [],
        nextSteps: [],
        actions: [],
        urgentSteps: [],
        breakdown: [],
        disagreement: false,
        matchedConfirmed: false,
        published: false,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await CaseService.addMessage(
      session,
      scamCase: c,
      role: 'user',
      kind: 'scan_input',
      text: 'Scanning…',
      status: 'pending',
    );
    return c;
  }

  /// Submits pasted text (or text captured by the extension).
  Future<int> submitText(
    Session session,
    String token,
    String text,
    String source, {
    List<ScanLink>? links,
    String? pageUrl,
    String? sender,
  }) async {
    final user = await requireUser(session, token);
    if (text.trim().isEmpty || text.length > _maxText) {
      throw PhishGuardException(
        message: 'Please enter between 1 and $_maxText characters.',
        code: 'invalid_input',
      );
    }
    if (source != 'web' && source != 'extension') {
      throw PhishGuardException(
        message: 'Invalid source.',
        code: 'invalid_input',
      );
    }
    if ((links?.length ?? 0) > _maxLinks) {
      throw PhishGuardException(
        message: 'Too many links.',
        code: 'invalid_input',
      );
    }
    await _checkRateLimit(session, user.id!);

    final c = await _createCase(session, user, source, 'text');
    N8nService.dispatchScan(
      session.serverpod,
      caseId: c.id!,
      userId: user.id!,
      source: source,
      text: text,
      pageUrl: pageUrl,
      sender: sender,
      links: links ?? const [],
    );
    return c.id!;
  }

  /// Submits a PNG or JPEG screenshot (max 4 MB). The image is not stored.
  Future<int> submitImage(
    Session session,
    String token,
    ByteData bytes,
    String mimeType,
  ) async {
    final user = await requireUser(session, token);
    // Accept image/jpg as an alias of image/jpeg.
    final mime = mimeType.toLowerCase() == 'image/jpg'
        ? 'image/jpeg'
        : mimeType.toLowerCase();
    if (mime != 'image/png' && mime != 'image/jpeg') {
      throw PhishGuardException(
        message: 'Please upload a PNG, JPG or JPEG image.',
        code: 'invalid_input',
      );
    }
    if (bytes.lengthInBytes == 0 || bytes.lengthInBytes > _maxImageBytes) {
      throw PhishGuardException(
        message: 'The image must be smaller than 4 MB.',
        code: 'invalid_input',
      );
    }
    await _checkRateLimit(session, user.id!);

    final c = await _createCase(session, user, 'web', 'image');
    N8nService.dispatchScan(
      session.serverpod,
      caseId: c.id!,
      userId: user.id!,
      source: 'web',
      imageBase64: base64Encode(
        bytes.buffer.asUint8List(
          bytes.offsetInBytes,
          bytes.lengthInBytes,
        ),
      ),
      imageMime: mime,
    );
    return c.id!;
  }
}

/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// A link found in a scanned message or page.
abstract class ScanLink
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ScanLink._({
    required this.text,
    required this.href,
  });

  factory ScanLink({
    required String text,
    required String href,
  }) = _ScanLinkImpl;

  factory ScanLink.fromJson(Map<String, dynamic> jsonSerialization) {
    return ScanLink(
      text: jsonSerialization['text'] as String,
      href: jsonSerialization['href'] as String,
    );
  }

  String text;

  String href;

  /// Returns a shallow copy of this [ScanLink]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ScanLink copyWith({
    String? text,
    String? href,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ScanLink',
      'text': text,
      'href': href,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ScanLink',
      'text': text,
      'href': href,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ScanLinkImpl extends ScanLink {
  _ScanLinkImpl({
    required String text,
    required String href,
  }) : super._(
         text: text,
         href: href,
       );

  /// Returns a shallow copy of this [ScanLink]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ScanLink copyWith({
    String? text,
    String? href,
  }) {
    return ScanLink(
      text: text ?? this.text,
      href: href ?? this.href,
    );
  }
}

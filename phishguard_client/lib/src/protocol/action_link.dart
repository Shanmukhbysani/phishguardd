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

/// A report action button (label + tel:/https link).
abstract class ActionLink
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ActionLink._({
    required this.label,
    required this.url,
  });

  factory ActionLink({
    required String label,
    required String url,
  }) = _ActionLinkImpl;

  factory ActionLink.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActionLink(
      label: jsonSerialization['label'] as String,
      url: jsonSerialization['url'] as String,
    );
  }

  String label;

  String url;

  /// Returns a shallow copy of this [ActionLink]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ActionLink copyWith({
    String? label,
    String? url,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActionLink',
      'label': label,
      'url': url,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActionLink',
      'label': label,
      'url': url,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ActionLinkImpl extends ActionLink {
  _ActionLinkImpl({
    required String label,
    required String url,
  }) : super._(
         label: label,
         url: url,
       );

  /// Returns a shallow copy of this [ActionLink]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ActionLink copyWith({
    String? label,
    String? url,
  }) {
    return ActionLink(
      label: label ?? this.label,
      url: url ?? this.url,
    );
  }
}

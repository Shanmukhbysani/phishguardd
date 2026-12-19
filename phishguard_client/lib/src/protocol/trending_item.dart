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
import 'package:phishguard_client/src/protocol/protocol.dart' as _iodhl89e;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// A published, reviewer-approved example for the community feed. No personal data.
abstract class TrendingItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TrendingItem._({
    this.scamType,
    required this.snippet,
    required this.reasons,
    required this.createdAt,
  });

  factory TrendingItem({
    String? scamType,
    required String snippet,
    required List<String> reasons,
    required DateTime createdAt,
  }) = _TrendingItemImpl;

  factory TrendingItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return TrendingItem(
      scamType: jsonSerialization['scamType'] as String?,
      snippet: jsonSerialization['snippet'] as String,
      reasons: _iodhl89e.Protocol().deserialize<List<String>>(
        jsonSerialization['reasons'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  String? scamType;

  String snippet;

  List<String> reasons;

  DateTime createdAt;

  /// Returns a shallow copy of this [TrendingItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TrendingItem copyWith({
    String? scamType,
    String? snippet,
    List<String>? reasons,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TrendingItem',
      if (scamType != null) 'scamType': scamType,
      'snippet': snippet,
      'reasons': reasons.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TrendingItem',
      if (scamType != null) 'scamType': scamType,
      'snippet': snippet,
      'reasons': reasons.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TrendingItemImpl extends TrendingItem {
  _TrendingItemImpl({
    String? scamType,
    required String snippet,
    required List<String> reasons,
    required DateTime createdAt,
  }) : super._(
         scamType: scamType,
         snippet: snippet,
         reasons: reasons,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TrendingItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TrendingItem copyWith({
    Object? scamType = _Undefined,
    String? snippet,
    List<String>? reasons,
    DateTime? createdAt,
  }) {
    return TrendingItem(
      scamType: scamType is String? ? scamType : this.scamType,
      snippet: snippet ?? this.snippet,
      reasons: reasons ?? this.reasons.map((e0) => e0).toList(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

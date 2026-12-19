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

/// Number of published cases for one scam type.
abstract class ScamTypeCount
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ScamTypeCount._({
    required this.scamType,
    required this.count,
  });

  factory ScamTypeCount({
    required String scamType,
    required int count,
  }) = _ScamTypeCountImpl;

  factory ScamTypeCount.fromJson(Map<String, dynamic> jsonSerialization) {
    return ScamTypeCount(
      scamType: jsonSerialization['scamType'] as String,
      count: jsonSerialization['count'] as int,
    );
  }

  String scamType;

  int count;

  /// Returns a shallow copy of this [ScamTypeCount]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ScamTypeCount copyWith({
    String? scamType,
    int? count,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ScamTypeCount',
      'scamType': scamType,
      'count': count,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ScamTypeCount',
      'scamType': scamType,
      'count': count,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ScamTypeCountImpl extends ScamTypeCount {
  _ScamTypeCountImpl({
    required String scamType,
    required int count,
  }) : super._(
         scamType: scamType,
         count: count,
       );

  /// Returns a shallow copy of this [ScamTypeCount]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ScamTypeCount copyWith({
    String? scamType,
    int? count,
  }) {
    return ScamTypeCount(
      scamType: scamType ?? this.scamType,
      count: count ?? this.count,
    );
  }
}

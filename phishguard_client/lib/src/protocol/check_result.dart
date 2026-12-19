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

/// One check in the score breakdown. status: ok, skipped, not_applicable.
abstract class CheckResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CheckResult._({
    required this.check,
    required this.label,
    required this.status,
    required this.points,
    required this.max,
    this.detail,
  });

  factory CheckResult({
    required String check,
    required String label,
    required String status,
    required int points,
    required int max,
    String? detail,
  }) = _CheckResultImpl;

  factory CheckResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return CheckResult(
      check: jsonSerialization['check'] as String,
      label: jsonSerialization['label'] as String,
      status: jsonSerialization['status'] as String,
      points: jsonSerialization['points'] as int,
      max: jsonSerialization['max'] as int,
      detail: jsonSerialization['detail'] as String?,
    );
  }

  String check;

  String label;

  String status;

  int points;

  int max;

  String? detail;

  /// Returns a shallow copy of this [CheckResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CheckResult copyWith({
    String? check,
    String? label,
    String? status,
    int? points,
    int? max,
    String? detail,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CheckResult',
      'check': check,
      'label': label,
      'status': status,
      'points': points,
      'max': max,
      if (detail != null) 'detail': detail,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CheckResult',
      'check': check,
      'label': label,
      'status': status,
      'points': points,
      'max': max,
      if (detail != null) 'detail': detail,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CheckResultImpl extends CheckResult {
  _CheckResultImpl({
    required String check,
    required String label,
    required String status,
    required int points,
    required int max,
    String? detail,
  }) : super._(
         check: check,
         label: label,
         status: status,
         points: points,
         max: max,
         detail: detail,
       );

  /// Returns a shallow copy of this [CheckResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CheckResult copyWith({
    String? check,
    String? label,
    String? status,
    int? points,
    int? max,
    Object? detail = _Undefined,
  }) {
    return CheckResult(
      check: check ?? this.check,
      label: label ?? this.label,
      status: status ?? this.status,
      points: points ?? this.points,
      max: max ?? this.max,
      detail: detail is String? ? detail : this.detail,
    );
  }
}

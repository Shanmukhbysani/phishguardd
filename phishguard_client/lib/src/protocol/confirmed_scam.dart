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

/// Reviewer-confirmed scam indicator. UPI/phone values are salted SHA-256 hashes.
abstract class ConfirmedScam
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConfirmedScam._({
    this.id,
    required this.indicatorType,
    required this.indicatorValue,
    this.scamType,
    required this.verifiedBy,
    required this.verifiedAt,
    required this.seenCount,
    this.lastSeenAt,
  });

  factory ConfirmedScam({
    int? id,
    required String indicatorType,
    required String indicatorValue,
    String? scamType,
    required String verifiedBy,
    required DateTime verifiedAt,
    required int seenCount,
    DateTime? lastSeenAt,
  }) = _ConfirmedScamImpl;

  factory ConfirmedScam.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConfirmedScam(
      id: jsonSerialization['id'] as int?,
      indicatorType: jsonSerialization['indicatorType'] as String,
      indicatorValue: jsonSerialization['indicatorValue'] as String,
      scamType: jsonSerialization['scamType'] as String?,
      verifiedBy: jsonSerialization['verifiedBy'] as String,
      verifiedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['verifiedAt'],
      ),
      seenCount: jsonSerialization['seenCount'] as int,
      lastSeenAt: jsonSerialization['lastSeenAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastSeenAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String indicatorType;

  String indicatorValue;

  String? scamType;

  String verifiedBy;

  DateTime verifiedAt;

  int seenCount;

  DateTime? lastSeenAt;

  /// Returns a shallow copy of this [ConfirmedScam]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConfirmedScam copyWith({
    int? id,
    String? indicatorType,
    String? indicatorValue,
    String? scamType,
    String? verifiedBy,
    DateTime? verifiedAt,
    int? seenCount,
    DateTime? lastSeenAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConfirmedScam',
      if (id != null) 'id': id,
      'indicatorType': indicatorType,
      'indicatorValue': indicatorValue,
      if (scamType != null) 'scamType': scamType,
      'verifiedBy': verifiedBy,
      'verifiedAt': verifiedAt.toJson(),
      'seenCount': seenCount,
      if (lastSeenAt != null) 'lastSeenAt': lastSeenAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConfirmedScam',
      if (id != null) 'id': id,
      'indicatorType': indicatorType,
      'indicatorValue': indicatorValue,
      if (scamType != null) 'scamType': scamType,
      'verifiedBy': verifiedBy,
      'verifiedAt': verifiedAt.toJson(),
      'seenCount': seenCount,
      if (lastSeenAt != null) 'lastSeenAt': lastSeenAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConfirmedScamImpl extends ConfirmedScam {
  _ConfirmedScamImpl({
    int? id,
    required String indicatorType,
    required String indicatorValue,
    String? scamType,
    required String verifiedBy,
    required DateTime verifiedAt,
    required int seenCount,
    DateTime? lastSeenAt,
  }) : super._(
         id: id,
         indicatorType: indicatorType,
         indicatorValue: indicatorValue,
         scamType: scamType,
         verifiedBy: verifiedBy,
         verifiedAt: verifiedAt,
         seenCount: seenCount,
         lastSeenAt: lastSeenAt,
       );

  /// Returns a shallow copy of this [ConfirmedScam]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConfirmedScam copyWith({
    Object? id = _Undefined,
    String? indicatorType,
    String? indicatorValue,
    Object? scamType = _Undefined,
    String? verifiedBy,
    DateTime? verifiedAt,
    int? seenCount,
    DateTime? lastSeenAt = const _isc.$UndefinedDateTime(),
  }) {
    return ConfirmedScam(
      id: id is int? ? id : this.id,
      indicatorType: indicatorType ?? this.indicatorType,
      indicatorValue: indicatorValue ?? this.indicatorValue,
      scamType: scamType is String? ? scamType : this.scamType,
      verifiedBy: verifiedBy ?? this.verifiedBy,
      verifiedAt: verifiedAt ?? this.verifiedAt,
      seenCount: seenCount ?? this.seenCount,
      lastSeenAt: lastSeenAt is _isc.UndefinedSentinel
          ? this.lastSeenAt
          : lastSeenAt,
    );
  }
}

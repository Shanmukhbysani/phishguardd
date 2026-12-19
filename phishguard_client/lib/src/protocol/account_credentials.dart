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

/// Returned once when a device account is created or an extension is paired.
abstract class AccountCredentials
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AccountCredentials._({
    required this.token,
    this.pairingCode,
  });

  factory AccountCredentials({
    required String token,
    String? pairingCode,
  }) = _AccountCredentialsImpl;

  factory AccountCredentials.fromJson(Map<String, dynamic> jsonSerialization) {
    return AccountCredentials(
      token: jsonSerialization['token'] as String,
      pairingCode: jsonSerialization['pairingCode'] as String?,
    );
  }

  String token;

  String? pairingCode;

  /// Returns a shallow copy of this [AccountCredentials]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AccountCredentials copyWith({
    String? token,
    String? pairingCode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AccountCredentials',
      'token': token,
      if (pairingCode != null) 'pairingCode': pairingCode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AccountCredentials',
      'token': token,
      if (pairingCode != null) 'pairingCode': pairingCode,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AccountCredentialsImpl extends AccountCredentials {
  _AccountCredentialsImpl({
    required String token,
    String? pairingCode,
  }) : super._(
         token: token,
         pairingCode: pairingCode,
       );

  /// Returns a shallow copy of this [AccountCredentials]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AccountCredentials copyWith({
    String? token,
    Object? pairingCode = _Undefined,
  }) {
    return AccountCredentials(
      token: token ?? this.token,
      pairingCode: pairingCode is String? ? pairingCode : this.pairingCode,
    );
  }
}

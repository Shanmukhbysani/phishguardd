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

/// Clear, safe error returned to clients (never contains tokens or secrets).
abstract class PhishGuardException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  PhishGuardException._({
    required this.message,
    required this.code,
  });

  factory PhishGuardException({
    required String message,
    required String code,
  }) = _PhishGuardExceptionImpl;

  factory PhishGuardException.fromJson(Map<String, dynamic> jsonSerialization) {
    return PhishGuardException(
      message: jsonSerialization['message'] as String,
      code: jsonSerialization['code'] as String,
    );
  }

  String message;

  String code;

  /// Returns a shallow copy of this [PhishGuardException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PhishGuardException copyWith({
    String? message,
    String? code,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PhishGuardException',
      'message': message,
      'code': code,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PhishGuardException',
      'message': message,
      'code': code,
    };
  }

  @override
  String toString() {
    return 'PhishGuardException(message: $message, code: $code)';
  }
}

class _PhishGuardExceptionImpl extends PhishGuardException {
  _PhishGuardExceptionImpl({
    required String message,
    required String code,
  }) : super._(
         message: message,
         code: code,
       );

  /// Returns a shallow copy of this [PhishGuardException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PhishGuardException copyWith({
    String? message,
    String? code,
  }) {
    return PhishGuardException(
      message: message ?? this.message,
      code: code ?? this.code,
    );
  }
}

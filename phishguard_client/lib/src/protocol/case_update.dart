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
import 'chat_message.dart' as _ivuncx2e;
import 'scam_case.dart' as _ijfq3gos;

/// Pushed on the cases.watch stream: the case and all its chat messages.
abstract class CaseUpdate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CaseUpdate._({
    required this.scamCase,
    required this.messages,
  });

  factory CaseUpdate({
    required _ijfq3gos.ScamCase scamCase,
    required List<_ivuncx2e.ChatMessage> messages,
  }) = _CaseUpdateImpl;

  factory CaseUpdate.fromJson(Map<String, dynamic> jsonSerialization) {
    return CaseUpdate(
      scamCase: _iodhl89e.Protocol().deserialize<_ijfq3gos.ScamCase>(
        jsonSerialization['scamCase'],
      ),
      messages: _iodhl89e.Protocol().deserialize<List<_ivuncx2e.ChatMessage>>(
        jsonSerialization['messages'],
      ),
    );
  }

  _ijfq3gos.ScamCase scamCase;

  List<_ivuncx2e.ChatMessage> messages;

  /// Returns a shallow copy of this [CaseUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CaseUpdate copyWith({
    _ijfq3gos.ScamCase? scamCase,
    List<_ivuncx2e.ChatMessage>? messages,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CaseUpdate',
      'scamCase': scamCase.toJson(),
      'messages': messages.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CaseUpdate',
      'scamCase': scamCase.toJsonForProtocol(),
      'messages': messages.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CaseUpdateImpl extends CaseUpdate {
  _CaseUpdateImpl({
    required _ijfq3gos.ScamCase scamCase,
    required List<_ivuncx2e.ChatMessage> messages,
  }) : super._(
         scamCase: scamCase,
         messages: messages,
       );

  /// Returns a shallow copy of this [CaseUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CaseUpdate copyWith({
    _ijfq3gos.ScamCase? scamCase,
    List<_ivuncx2e.ChatMessage>? messages,
  }) {
    return CaseUpdate(
      scamCase: scamCase ?? this.scamCase.copyWith(),
      messages: messages ?? this.messages.map((e0) => e0.copyWith()).toList(),
    );
  }
}

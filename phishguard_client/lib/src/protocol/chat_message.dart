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

/// One message in a chat (case).
abstract class ChatMessage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ChatMessage._({
    this.id,
    required this.caseId,
    required this.userId,
    required this.role,
    required this.kind,
    required this.text,
    required this.status,
    required this.createdAt,
  });

  factory ChatMessage({
    int? id,
    required int caseId,
    required int userId,
    required String role,
    required String kind,
    required String text,
    required String status,
    required DateTime createdAt,
  }) = _ChatMessageImpl;

  factory ChatMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChatMessage(
      id: jsonSerialization['id'] as int?,
      caseId: jsonSerialization['caseId'] as int,
      userId: jsonSerialization['userId'] as int,
      role: jsonSerialization['role'] as String,
      kind: jsonSerialization['kind'] as String,
      text: jsonSerialization['text'] as String,
      status: jsonSerialization['status'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int caseId;

  int userId;

  String role;

  String kind;

  String text;

  String status;

  DateTime createdAt;

  /// Returns a shallow copy of this [ChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ChatMessage copyWith({
    int? id,
    int? caseId,
    int? userId,
    String? role,
    String? kind,
    String? text,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChatMessage',
      if (id != null) 'id': id,
      'caseId': caseId,
      'userId': userId,
      'role': role,
      'kind': kind,
      'text': text,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ChatMessage',
      if (id != null) 'id': id,
      'caseId': caseId,
      'userId': userId,
      'role': role,
      'kind': kind,
      'text': text,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChatMessageImpl extends ChatMessage {
  _ChatMessageImpl({
    int? id,
    required int caseId,
    required int userId,
    required String role,
    required String kind,
    required String text,
    required String status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         caseId: caseId,
         userId: userId,
         role: role,
         kind: kind,
         text: text,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ChatMessage copyWith({
    Object? id = _Undefined,
    int? caseId,
    int? userId,
    String? role,
    String? kind,
    String? text,
    String? status,
    DateTime? createdAt,
  }) {
    return ChatMessage(
      id: id is int? ? id : this.id,
      caseId: caseId ?? this.caseId,
      userId: userId ?? this.userId,
      role: role ?? this.role,
      kind: kind ?? this.kind,
      text: text ?? this.text,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

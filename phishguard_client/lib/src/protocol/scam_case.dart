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
import 'action_link.dart' as _ipgztt6x;
import 'check_result.dart' as _ikygzqpv;

/// One case = one chat. Raw text is never stored, only n8n's masked text.
abstract class ScamCase
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ScamCase._({
    this.id,
    required this.userId,
    required this.source,
    required this.inputType,
    required this.status,
    this.maskedText,
    required this.urls,
    required this.domains,
    required this.upiIds,
    this.score,
    this.verdict,
    this.scamType,
    this.language,
    required this.reasons,
    this.userReason,
    required this.nextSteps,
    this.whatHappensNext,
    required this.actions,
    required this.urgentSteps,
    required this.breakdown,
    this.checksCompleted,
    required this.disagreement,
    required this.matchedConfirmed,
    this.verifiedBy,
    this.reviewerDecision,
    required this.published,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ScamCase({
    int? id,
    required int userId,
    required String source,
    required String inputType,
    required String status,
    String? maskedText,
    required List<String> urls,
    required List<String> domains,
    required List<String> upiIds,
    int? score,
    String? verdict,
    String? scamType,
    String? language,
    required List<String> reasons,
    String? userReason,
    required List<String> nextSteps,
    String? whatHappensNext,
    required List<_ipgztt6x.ActionLink> actions,
    required List<String> urgentSteps,
    required List<_ikygzqpv.CheckResult> breakdown,
    String? checksCompleted,
    required bool disagreement,
    required bool matchedConfirmed,
    String? verifiedBy,
    String? reviewerDecision,
    required bool published,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ScamCaseImpl;

  factory ScamCase.fromJson(Map<String, dynamic> jsonSerialization) {
    return ScamCase(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      source: jsonSerialization['source'] as String,
      inputType: jsonSerialization['inputType'] as String,
      status: jsonSerialization['status'] as String,
      maskedText: jsonSerialization['maskedText'] as String?,
      urls: _iodhl89e.Protocol().deserialize<List<String>>(
        jsonSerialization['urls'],
      ),
      domains: _iodhl89e.Protocol().deserialize<List<String>>(
        jsonSerialization['domains'],
      ),
      upiIds: _iodhl89e.Protocol().deserialize<List<String>>(
        jsonSerialization['upiIds'],
      ),
      score: jsonSerialization['score'] as int?,
      verdict: jsonSerialization['verdict'] as String?,
      scamType: jsonSerialization['scamType'] as String?,
      language: jsonSerialization['language'] as String?,
      reasons: _iodhl89e.Protocol().deserialize<List<String>>(
        jsonSerialization['reasons'],
      ),
      userReason: jsonSerialization['userReason'] as String?,
      nextSteps: _iodhl89e.Protocol().deserialize<List<String>>(
        jsonSerialization['nextSteps'],
      ),
      whatHappensNext: jsonSerialization['whatHappensNext'] as String?,
      actions: _iodhl89e.Protocol().deserialize<List<_ipgztt6x.ActionLink>>(
        jsonSerialization['actions'],
      ),
      urgentSteps: _iodhl89e.Protocol().deserialize<List<String>>(
        jsonSerialization['urgentSteps'],
      ),
      breakdown: _iodhl89e.Protocol().deserialize<List<_ikygzqpv.CheckResult>>(
        jsonSerialization['breakdown'],
      ),
      checksCompleted: jsonSerialization['checksCompleted'] as String?,
      disagreement: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['disagreement'],
      ),
      matchedConfirmed: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['matchedConfirmed'],
      ),
      verifiedBy: jsonSerialization['verifiedBy'] as String?,
      reviewerDecision: jsonSerialization['reviewerDecision'] as String?,
      published: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['published'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  String source;

  String inputType;

  String status;

  String? maskedText;

  List<String> urls;

  List<String> domains;

  List<String> upiIds;

  int? score;

  String? verdict;

  String? scamType;

  String? language;

  List<String> reasons;

  String? userReason;

  List<String> nextSteps;

  String? whatHappensNext;

  List<_ipgztt6x.ActionLink> actions;

  List<String> urgentSteps;

  List<_ikygzqpv.CheckResult> breakdown;

  String? checksCompleted;

  bool disagreement;

  bool matchedConfirmed;

  String? verifiedBy;

  String? reviewerDecision;

  bool published;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ScamCase]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ScamCase copyWith({
    int? id,
    int? userId,
    String? source,
    String? inputType,
    String? status,
    String? maskedText,
    List<String>? urls,
    List<String>? domains,
    List<String>? upiIds,
    int? score,
    String? verdict,
    String? scamType,
    String? language,
    List<String>? reasons,
    String? userReason,
    List<String>? nextSteps,
    String? whatHappensNext,
    List<_ipgztt6x.ActionLink>? actions,
    List<String>? urgentSteps,
    List<_ikygzqpv.CheckResult>? breakdown,
    String? checksCompleted,
    bool? disagreement,
    bool? matchedConfirmed,
    String? verifiedBy,
    String? reviewerDecision,
    bool? published,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ScamCase',
      if (id != null) 'id': id,
      'userId': userId,
      'source': source,
      'inputType': inputType,
      'status': status,
      if (maskedText != null) 'maskedText': maskedText,
      'urls': urls.toJson(),
      'domains': domains.toJson(),
      'upiIds': upiIds.toJson(),
      if (score != null) 'score': score,
      if (verdict != null) 'verdict': verdict,
      if (scamType != null) 'scamType': scamType,
      if (language != null) 'language': language,
      'reasons': reasons.toJson(),
      if (userReason != null) 'userReason': userReason,
      'nextSteps': nextSteps.toJson(),
      if (whatHappensNext != null) 'whatHappensNext': whatHappensNext,
      'actions': actions.toJson(valueToJson: (v) => v.toJson()),
      'urgentSteps': urgentSteps.toJson(),
      'breakdown': breakdown.toJson(valueToJson: (v) => v.toJson()),
      if (checksCompleted != null) 'checksCompleted': checksCompleted,
      'disagreement': disagreement,
      'matchedConfirmed': matchedConfirmed,
      if (verifiedBy != null) 'verifiedBy': verifiedBy,
      if (reviewerDecision != null) 'reviewerDecision': reviewerDecision,
      'published': published,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ScamCase',
      if (id != null) 'id': id,
      'userId': userId,
      'source': source,
      'inputType': inputType,
      'status': status,
      if (maskedText != null) 'maskedText': maskedText,
      'urls': urls.toJson(),
      'domains': domains.toJson(),
      'upiIds': upiIds.toJson(),
      if (score != null) 'score': score,
      if (verdict != null) 'verdict': verdict,
      if (scamType != null) 'scamType': scamType,
      if (language != null) 'language': language,
      'reasons': reasons.toJson(),
      if (userReason != null) 'userReason': userReason,
      'nextSteps': nextSteps.toJson(),
      if (whatHappensNext != null) 'whatHappensNext': whatHappensNext,
      'actions': actions.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'urgentSteps': urgentSteps.toJson(),
      'breakdown': breakdown.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (checksCompleted != null) 'checksCompleted': checksCompleted,
      'disagreement': disagreement,
      'matchedConfirmed': matchedConfirmed,
      if (verifiedBy != null) 'verifiedBy': verifiedBy,
      if (reviewerDecision != null) 'reviewerDecision': reviewerDecision,
      'published': published,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ScamCaseImpl extends ScamCase {
  _ScamCaseImpl({
    int? id,
    required int userId,
    required String source,
    required String inputType,
    required String status,
    String? maskedText,
    required List<String> urls,
    required List<String> domains,
    required List<String> upiIds,
    int? score,
    String? verdict,
    String? scamType,
    String? language,
    required List<String> reasons,
    String? userReason,
    required List<String> nextSteps,
    String? whatHappensNext,
    required List<_ipgztt6x.ActionLink> actions,
    required List<String> urgentSteps,
    required List<_ikygzqpv.CheckResult> breakdown,
    String? checksCompleted,
    required bool disagreement,
    required bool matchedConfirmed,
    String? verifiedBy,
    String? reviewerDecision,
    required bool published,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         source: source,
         inputType: inputType,
         status: status,
         maskedText: maskedText,
         urls: urls,
         domains: domains,
         upiIds: upiIds,
         score: score,
         verdict: verdict,
         scamType: scamType,
         language: language,
         reasons: reasons,
         userReason: userReason,
         nextSteps: nextSteps,
         whatHappensNext: whatHappensNext,
         actions: actions,
         urgentSteps: urgentSteps,
         breakdown: breakdown,
         checksCompleted: checksCompleted,
         disagreement: disagreement,
         matchedConfirmed: matchedConfirmed,
         verifiedBy: verifiedBy,
         reviewerDecision: reviewerDecision,
         published: published,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ScamCase]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ScamCase copyWith({
    Object? id = _Undefined,
    int? userId,
    String? source,
    String? inputType,
    String? status,
    Object? maskedText = _Undefined,
    List<String>? urls,
    List<String>? domains,
    List<String>? upiIds,
    Object? score = _Undefined,
    Object? verdict = _Undefined,
    Object? scamType = _Undefined,
    Object? language = _Undefined,
    List<String>? reasons,
    Object? userReason = _Undefined,
    List<String>? nextSteps,
    Object? whatHappensNext = _Undefined,
    List<_ipgztt6x.ActionLink>? actions,
    List<String>? urgentSteps,
    List<_ikygzqpv.CheckResult>? breakdown,
    Object? checksCompleted = _Undefined,
    bool? disagreement,
    bool? matchedConfirmed,
    Object? verifiedBy = _Undefined,
    Object? reviewerDecision = _Undefined,
    bool? published,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ScamCase(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      source: source ?? this.source,
      inputType: inputType ?? this.inputType,
      status: status ?? this.status,
      maskedText: maskedText is String? ? maskedText : this.maskedText,
      urls: urls ?? this.urls.map((e0) => e0).toList(),
      domains: domains ?? this.domains.map((e0) => e0).toList(),
      upiIds: upiIds ?? this.upiIds.map((e0) => e0).toList(),
      score: score is int? ? score : this.score,
      verdict: verdict is String? ? verdict : this.verdict,
      scamType: scamType is String? ? scamType : this.scamType,
      language: language is String? ? language : this.language,
      reasons: reasons ?? this.reasons.map((e0) => e0).toList(),
      userReason: userReason is String? ? userReason : this.userReason,
      nextSteps: nextSteps ?? this.nextSteps.map((e0) => e0).toList(),
      whatHappensNext: whatHappensNext is String?
          ? whatHappensNext
          : this.whatHappensNext,
      actions: actions ?? this.actions.map((e0) => e0.copyWith()).toList(),
      urgentSteps: urgentSteps ?? this.urgentSteps.map((e0) => e0).toList(),
      breakdown:
          breakdown ?? this.breakdown.map((e0) => e0.copyWith()).toList(),
      checksCompleted: checksCompleted is String?
          ? checksCompleted
          : this.checksCompleted,
      disagreement: disagreement ?? this.disagreement,
      matchedConfirmed: matchedConfirmed ?? this.matchedConfirmed,
      verifiedBy: verifiedBy is String? ? verifiedBy : this.verifiedBy,
      reviewerDecision: reviewerDecision is String?
          ? reviewerDecision
          : this.reviewerDecision,
      published: published ?? this.published,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

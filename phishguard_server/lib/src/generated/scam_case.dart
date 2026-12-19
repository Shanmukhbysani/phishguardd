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
import 'dart:async' as _ida;
import 'package:phishguard_server/src/generated/protocol.dart' as _iqv1n1u4;
import 'package:serverpod/serverpod.dart' as _is;
import 'action_link.dart' as _ipgztt6x;
import 'check_result.dart' as _ikygzqpv;

/// One case = one chat. Raw text is never stored, only n8n's masked text.
abstract class ScamCase
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      urls: _iqv1n1u4.Protocol().deserialize<List<String>>(
        jsonSerialization['urls'],
      ),
      domains: _iqv1n1u4.Protocol().deserialize<List<String>>(
        jsonSerialization['domains'],
      ),
      upiIds: _iqv1n1u4.Protocol().deserialize<List<String>>(
        jsonSerialization['upiIds'],
      ),
      score: jsonSerialization['score'] as int?,
      verdict: jsonSerialization['verdict'] as String?,
      scamType: jsonSerialization['scamType'] as String?,
      language: jsonSerialization['language'] as String?,
      reasons: _iqv1n1u4.Protocol().deserialize<List<String>>(
        jsonSerialization['reasons'],
      ),
      userReason: jsonSerialization['userReason'] as String?,
      nextSteps: _iqv1n1u4.Protocol().deserialize<List<String>>(
        jsonSerialization['nextSteps'],
      ),
      whatHappensNext: jsonSerialization['whatHappensNext'] as String?,
      actions: _iqv1n1u4.Protocol().deserialize<List<_ipgztt6x.ActionLink>>(
        jsonSerialization['actions'],
      ),
      urgentSteps: _iqv1n1u4.Protocol().deserialize<List<String>>(
        jsonSerialization['urgentSteps'],
      ),
      breakdown: _iqv1n1u4.Protocol().deserialize<List<_ikygzqpv.CheckResult>>(
        jsonSerialization['breakdown'],
      ),
      checksCompleted: jsonSerialization['checksCompleted'] as String?,
      disagreement: _is.BoolJsonExtension.fromJson(
        jsonSerialization['disagreement'],
      ),
      matchedConfirmed: _is.BoolJsonExtension.fromJson(
        jsonSerialization['matchedConfirmed'],
      ),
      verifiedBy: jsonSerialization['verifiedBy'] as String?,
      reviewerDecision: jsonSerialization['reviewerDecision'] as String?,
      published: _is.BoolJsonExtension.fromJson(jsonSerialization['published']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ScamCaseTable();

  static const db = ScamCaseRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ScamCase]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static ScamCaseInclude include() {
    return ScamCaseInclude._();
  }

  static ScamCaseIncludeList includeList({
    _is.WhereExpressionBuilder<ScamCaseTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ScamCaseTable>? orderBy,
    _is.OrderByListBuilder<ScamCaseTable>? orderByList,
    ScamCaseInclude? include,
  }) {
    return ScamCaseIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ScamCase.t),
      orderByList: orderByList?.call(ScamCase.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class ScamCaseUpdateTable extends _is.UpdateTable<ScamCaseTable> {
  ScamCaseUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> source(String value) => _is.ColumnValue(
    table.source,
    value,
  );

  _is.ColumnValue<String, String> inputType(String value) => _is.ColumnValue(
    table.inputType,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> maskedText(String? value) => _is.ColumnValue(
    table.maskedText,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> urls(List<String> value) =>
      _is.ColumnValue(
        table.urls,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> domains(List<String> value) =>
      _is.ColumnValue(
        table.domains,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> upiIds(List<String> value) =>
      _is.ColumnValue(
        table.upiIds,
        value,
      );

  _is.ColumnValue<int, int> score(int? value) => _is.ColumnValue(
    table.score,
    value,
  );

  _is.ColumnValue<String, String> verdict(String? value) => _is.ColumnValue(
    table.verdict,
    value,
  );

  _is.ColumnValue<String, String> scamType(String? value) => _is.ColumnValue(
    table.scamType,
    value,
  );

  _is.ColumnValue<String, String> language(String? value) => _is.ColumnValue(
    table.language,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> reasons(List<String> value) =>
      _is.ColumnValue(
        table.reasons,
        value,
      );

  _is.ColumnValue<String, String> userReason(String? value) => _is.ColumnValue(
    table.userReason,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> nextSteps(List<String> value) =>
      _is.ColumnValue(
        table.nextSteps,
        value,
      );

  _is.ColumnValue<String, String> whatHappensNext(String? value) =>
      _is.ColumnValue(
        table.whatHappensNext,
        value,
      );

  _is.ColumnValue<List<_ipgztt6x.ActionLink>, List<_ipgztt6x.ActionLink>>
  actions(List<_ipgztt6x.ActionLink> value) => _is.ColumnValue(
    table.actions,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> urgentSteps(List<String> value) =>
      _is.ColumnValue(
        table.urgentSteps,
        value,
      );

  _is.ColumnValue<List<_ikygzqpv.CheckResult>, List<_ikygzqpv.CheckResult>>
  breakdown(List<_ikygzqpv.CheckResult> value) => _is.ColumnValue(
    table.breakdown,
    value,
  );

  _is.ColumnValue<String, String> checksCompleted(String? value) =>
      _is.ColumnValue(
        table.checksCompleted,
        value,
      );

  _is.ColumnValue<bool, bool> disagreement(bool value) => _is.ColumnValue(
    table.disagreement,
    value,
  );

  _is.ColumnValue<bool, bool> matchedConfirmed(bool value) => _is.ColumnValue(
    table.matchedConfirmed,
    value,
  );

  _is.ColumnValue<String, String> verifiedBy(String? value) => _is.ColumnValue(
    table.verifiedBy,
    value,
  );

  _is.ColumnValue<String, String> reviewerDecision(String? value) =>
      _is.ColumnValue(
        table.reviewerDecision,
        value,
      );

  _is.ColumnValue<bool, bool> published(bool value) => _is.ColumnValue(
    table.published,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class ScamCaseTable extends _is.Table<int?> {
  ScamCaseTable({super.tableRelation}) : super(tableName: 'scam_case') {
    updateTable = ScamCaseUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    source = _is.ColumnString(
      'source',
      this,
    );
    inputType = _is.ColumnString(
      'inputType',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    maskedText = _is.ColumnString(
      'maskedText',
      this,
    );
    urls = _is.ColumnSerializable<List<String>>(
      'urls',
      this,
    );
    domains = _is.ColumnSerializable<List<String>>(
      'domains',
      this,
    );
    upiIds = _is.ColumnSerializable<List<String>>(
      'upiIds',
      this,
    );
    score = _is.ColumnInt(
      'score',
      this,
    );
    verdict = _is.ColumnString(
      'verdict',
      this,
    );
    scamType = _is.ColumnString(
      'scamType',
      this,
    );
    language = _is.ColumnString(
      'language',
      this,
    );
    reasons = _is.ColumnSerializable<List<String>>(
      'reasons',
      this,
    );
    userReason = _is.ColumnString(
      'userReason',
      this,
    );
    nextSteps = _is.ColumnSerializable<List<String>>(
      'nextSteps',
      this,
    );
    whatHappensNext = _is.ColumnString(
      'whatHappensNext',
      this,
    );
    actions = _is.ColumnSerializable<List<_ipgztt6x.ActionLink>>(
      'actions',
      this,
    );
    urgentSteps = _is.ColumnSerializable<List<String>>(
      'urgentSteps',
      this,
    );
    breakdown = _is.ColumnSerializable<List<_ikygzqpv.CheckResult>>(
      'breakdown',
      this,
    );
    checksCompleted = _is.ColumnString(
      'checksCompleted',
      this,
    );
    disagreement = _is.ColumnBool(
      'disagreement',
      this,
    );
    matchedConfirmed = _is.ColumnBool(
      'matchedConfirmed',
      this,
    );
    verifiedBy = _is.ColumnString(
      'verifiedBy',
      this,
    );
    reviewerDecision = _is.ColumnString(
      'reviewerDecision',
      this,
    );
    published = _is.ColumnBool(
      'published',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final ScamCaseUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnString source;

  late final _is.ColumnString inputType;

  late final _is.ColumnString status;

  late final _is.ColumnString maskedText;

  late final _is.ColumnSerializable<List<String>> urls;

  late final _is.ColumnSerializable<List<String>> domains;

  late final _is.ColumnSerializable<List<String>> upiIds;

  late final _is.ColumnInt score;

  late final _is.ColumnString verdict;

  late final _is.ColumnString scamType;

  late final _is.ColumnString language;

  late final _is.ColumnSerializable<List<String>> reasons;

  late final _is.ColumnString userReason;

  late final _is.ColumnSerializable<List<String>> nextSteps;

  late final _is.ColumnString whatHappensNext;

  late final _is.ColumnSerializable<List<_ipgztt6x.ActionLink>> actions;

  late final _is.ColumnSerializable<List<String>> urgentSteps;

  late final _is.ColumnSerializable<List<_ikygzqpv.CheckResult>> breakdown;

  late final _is.ColumnString checksCompleted;

  late final _is.ColumnBool disagreement;

  late final _is.ColumnBool matchedConfirmed;

  late final _is.ColumnString verifiedBy;

  late final _is.ColumnString reviewerDecision;

  late final _is.ColumnBool published;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    source,
    inputType,
    status,
    maskedText,
    urls,
    domains,
    upiIds,
    score,
    verdict,
    scamType,
    language,
    reasons,
    userReason,
    nextSteps,
    whatHappensNext,
    actions,
    urgentSteps,
    breakdown,
    checksCompleted,
    disagreement,
    matchedConfirmed,
    verifiedBy,
    reviewerDecision,
    published,
    createdAt,
    updatedAt,
  ];
}

class ScamCaseInclude extends _is.IncludeObject {
  ScamCaseInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ScamCase.t;
}

class ScamCaseIncludeList extends _is.IncludeList {
  ScamCaseIncludeList._({
    _is.WhereExpressionBuilder<ScamCaseTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ScamCase.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ScamCase.t;
}

class ScamCaseRepository {
  const ScamCaseRepository._();

  /// Returns a list of [ScamCase]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<ScamCase>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ScamCaseTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ScamCaseTable>? orderBy,
    _is.OrderByListBuilder<ScamCaseTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ScamCase>(
      where: where?.call(ScamCase.t),
      orderBy: orderBy?.call(ScamCase.t),
      orderByList: orderByList?.call(ScamCase.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ScamCase]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `ScamCase.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<ScamCase>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ScamCaseTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ScamCaseTable>? orderBy,
    _is.OrderByListBuilder<ScamCaseTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ScamCase>(
      where: where?.call(ScamCase.t),
      orderBy: orderBy?.call(ScamCase.t),
      orderByList: orderByList?.call(ScamCase.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ScamCase] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<ScamCase?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ScamCaseTable>? where,
    int? offset,
    _is.OrderByBuilder<ScamCaseTable>? orderBy,
    _is.OrderByListBuilder<ScamCaseTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ScamCase>(
      where: where?.call(ScamCase.t),
      orderBy: orderBy?.call(ScamCase.t),
      orderByList: orderByList?.call(ScamCase.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ScamCase] by its [id] or null if no such row exists.
  Future<ScamCase?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ScamCase>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ScamCase]s in the list and returns the inserted rows.
  ///
  /// The returned [ScamCase]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScamCase>> insert(
    _is.DatabaseSession session,
    List<ScamCase> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ScamCase>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ScamCase] and returns the inserted row.
  ///
  /// The returned [ScamCase] will have its `id` field set.
  Future<ScamCase> insertRow(
    _is.DatabaseSession session,
    ScamCase row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ScamCase>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ScamCase]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [ScamCase]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScamCase>> upsert(
    _is.DatabaseSession session,
    List<ScamCase> rows, {
    required _is.ColumnSelections<ScamCaseTable> conflictColumns,
    _is.ColumnSelections<ScamCaseTable>? updateColumns,
    _is.WhereExpressionBuilder<ScamCaseTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ScamCase>(
      rows,
      conflictColumns: conflictColumns(ScamCase.t),
      updateColumns: updateColumns?.call(ScamCase.t),
      updateWhere: updateWhere?.call(ScamCase.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ScamCase] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [ScamCase] will have its `id` field set.
  Future<ScamCase?> upsertRow(
    _is.DatabaseSession session,
    ScamCase row, {
    required _is.ColumnSelections<ScamCaseTable> conflictColumns,
    _is.ColumnSelections<ScamCaseTable>? updateColumns,
    _is.WhereExpressionBuilder<ScamCaseTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ScamCase>(
      row,
      conflictColumns: conflictColumns(ScamCase.t),
      updateColumns: updateColumns?.call(ScamCase.t),
      updateWhere: updateWhere?.call(ScamCase.t),
      transaction: transaction,
    );
  }

  /// Updates all [ScamCase]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScamCase>> update(
    _is.DatabaseSession session,
    List<ScamCase> rows, {
    _is.ColumnSelections<ScamCaseTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ScamCase>(
      rows,
      columns: columns?.call(ScamCase.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ScamCase]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ScamCase> updateRow(
    _is.DatabaseSession session,
    ScamCase row, {
    _is.ColumnSelections<ScamCaseTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ScamCase>(
      row,
      columns: columns?.call(ScamCase.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ScamCase] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ScamCase?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ScamCaseUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ScamCase>(
      id,
      columnValues: columnValues(ScamCase.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ScamCase]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScamCase>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ScamCaseUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ScamCaseTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ScamCaseTable>? orderBy,
    _is.OrderByListBuilder<ScamCaseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ScamCase>(
      columnValues: columnValues(ScamCase.t.updateTable),
      where: where(ScamCase.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ScamCase.t),
      orderByList: orderByList?.call(ScamCase.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ScamCase]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScamCase>> delete(
    _is.DatabaseSession session,
    List<ScamCase> rows, {
    _is.OrderByBuilder<ScamCaseTable>? orderBy,
    _is.OrderByListBuilder<ScamCaseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ScamCase>(
      rows,
      orderBy: orderBy?.call(ScamCase.t),
      orderByList: orderByList?.call(ScamCase.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ScamCase].
  Future<ScamCase> deleteRow(
    _is.DatabaseSession session,
    ScamCase row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ScamCase>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScamCase>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ScamCaseTable> where,
    _is.OrderByBuilder<ScamCaseTable>? orderBy,
    _is.OrderByListBuilder<ScamCaseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ScamCase>(
      where: where(ScamCase.t),
      orderBy: orderBy?.call(ScamCase.t),
      orderByList: orderByList?.call(ScamCase.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ScamCaseTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ScamCase>(
      where: where?.call(ScamCase.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ScamCase] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ScamCaseTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ScamCase>(
      where: where(ScamCase.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

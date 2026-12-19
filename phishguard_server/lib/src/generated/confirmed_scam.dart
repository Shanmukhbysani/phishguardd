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
import 'package:serverpod/serverpod.dart' as _is;

/// Reviewer-confirmed scam indicator. UPI/phone values are salted SHA-256 hashes.
abstract class ConfirmedScam
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      verifiedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['verifiedAt'],
      ),
      seenCount: jsonSerialization['seenCount'] as int,
      lastSeenAt: jsonSerialization['lastSeenAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['lastSeenAt']),
    );
  }

  static final t = ConfirmedScamTable();

  static const db = ConfirmedScamRepository._();

  @override
  int? id;

  String indicatorType;

  String indicatorValue;

  String? scamType;

  String verifiedBy;

  DateTime verifiedAt;

  int seenCount;

  DateTime? lastSeenAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ConfirmedScam]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ConfirmedScam copyWith({
    int? id,
    String? indicatorType,
    String? indicatorValue,
    String? scamType,
    String? verifiedBy,
    DateTime? verifiedAt,
    int? seenCount,
    DateTime? lastSeenAt = const _is.$UndefinedDateTime(),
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

  static ConfirmedScamInclude include() {
    return ConfirmedScamInclude._();
  }

  static ConfirmedScamIncludeList includeList({
    _is.WhereExpressionBuilder<ConfirmedScamTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConfirmedScamTable>? orderBy,
    _is.OrderByListBuilder<ConfirmedScamTable>? orderByList,
    ConfirmedScamInclude? include,
  }) {
    return ConfirmedScamIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ConfirmedScam.t),
      orderByList: orderByList?.call(ConfirmedScam.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
  @override
  ConfirmedScam copyWith({
    Object? id = _Undefined,
    String? indicatorType,
    String? indicatorValue,
    Object? scamType = _Undefined,
    String? verifiedBy,
    DateTime? verifiedAt,
    int? seenCount,
    DateTime? lastSeenAt = const _is.$UndefinedDateTime(),
  }) {
    return ConfirmedScam(
      id: id is int? ? id : this.id,
      indicatorType: indicatorType ?? this.indicatorType,
      indicatorValue: indicatorValue ?? this.indicatorValue,
      scamType: scamType is String? ? scamType : this.scamType,
      verifiedBy: verifiedBy ?? this.verifiedBy,
      verifiedAt: verifiedAt ?? this.verifiedAt,
      seenCount: seenCount ?? this.seenCount,
      lastSeenAt: lastSeenAt is _is.UndefinedSentinel
          ? this.lastSeenAt
          : lastSeenAt,
    );
  }
}

class ConfirmedScamUpdateTable extends _is.UpdateTable<ConfirmedScamTable> {
  ConfirmedScamUpdateTable(super.table);

  _is.ColumnValue<String, String> indicatorType(String value) =>
      _is.ColumnValue(
        table.indicatorType,
        value,
      );

  _is.ColumnValue<String, String> indicatorValue(String value) =>
      _is.ColumnValue(
        table.indicatorValue,
        value,
      );

  _is.ColumnValue<String, String> scamType(String? value) => _is.ColumnValue(
    table.scamType,
    value,
  );

  _is.ColumnValue<String, String> verifiedBy(String value) => _is.ColumnValue(
    table.verifiedBy,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> verifiedAt(DateTime value) =>
      _is.ColumnValue(
        table.verifiedAt,
        value,
      );

  _is.ColumnValue<int, int> seenCount(int value) => _is.ColumnValue(
    table.seenCount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> lastSeenAt(DateTime? value) =>
      _is.ColumnValue(
        table.lastSeenAt,
        value,
      );
}

class ConfirmedScamTable extends _is.Table<int?> {
  ConfirmedScamTable({super.tableRelation})
    : super(tableName: 'confirmed_scam') {
    updateTable = ConfirmedScamUpdateTable(this);
    indicatorType = _is.ColumnString(
      'indicatorType',
      this,
    );
    indicatorValue = _is.ColumnString(
      'indicatorValue',
      this,
    );
    scamType = _is.ColumnString(
      'scamType',
      this,
    );
    verifiedBy = _is.ColumnString(
      'verifiedBy',
      this,
    );
    verifiedAt = _is.ColumnDateTime(
      'verifiedAt',
      this,
    );
    seenCount = _is.ColumnInt(
      'seenCount',
      this,
    );
    lastSeenAt = _is.ColumnDateTime(
      'lastSeenAt',
      this,
    );
  }

  late final ConfirmedScamUpdateTable updateTable;

  late final _is.ColumnString indicatorType;

  late final _is.ColumnString indicatorValue;

  late final _is.ColumnString scamType;

  late final _is.ColumnString verifiedBy;

  late final _is.ColumnDateTime verifiedAt;

  late final _is.ColumnInt seenCount;

  late final _is.ColumnDateTime lastSeenAt;

  @override
  List<_is.Column> get columns => [
    id,
    indicatorType,
    indicatorValue,
    scamType,
    verifiedBy,
    verifiedAt,
    seenCount,
    lastSeenAt,
  ];
}

class ConfirmedScamInclude extends _is.IncludeObject {
  ConfirmedScamInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ConfirmedScam.t;
}

class ConfirmedScamIncludeList extends _is.IncludeList {
  ConfirmedScamIncludeList._({
    _is.WhereExpressionBuilder<ConfirmedScamTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ConfirmedScam.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ConfirmedScam.t;
}

class ConfirmedScamRepository {
  const ConfirmedScamRepository._();

  /// Returns a list of [ConfirmedScam]s matching the given query parameters.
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
  Future<List<ConfirmedScam>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConfirmedScamTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConfirmedScamTable>? orderBy,
    _is.OrderByListBuilder<ConfirmedScamTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ConfirmedScam>(
      where: where?.call(ConfirmedScam.t),
      orderBy: orderBy?.call(ConfirmedScam.t),
      orderByList: orderByList?.call(ConfirmedScam.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ConfirmedScam]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ConfirmedScam.t`.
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
  _ida.Stream<List<ConfirmedScam>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConfirmedScamTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConfirmedScamTable>? orderBy,
    _is.OrderByListBuilder<ConfirmedScamTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ConfirmedScam>(
      where: where?.call(ConfirmedScam.t),
      orderBy: orderBy?.call(ConfirmedScam.t),
      orderByList: orderByList?.call(ConfirmedScam.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ConfirmedScam] matching the given query parameters.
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
  Future<ConfirmedScam?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConfirmedScamTable>? where,
    int? offset,
    _is.OrderByBuilder<ConfirmedScamTable>? orderBy,
    _is.OrderByListBuilder<ConfirmedScamTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ConfirmedScam>(
      where: where?.call(ConfirmedScam.t),
      orderBy: orderBy?.call(ConfirmedScam.t),
      orderByList: orderByList?.call(ConfirmedScam.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ConfirmedScam] by its [id] or null if no such row exists.
  Future<ConfirmedScam?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ConfirmedScam>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ConfirmedScam]s in the list and returns the inserted rows.
  ///
  /// The returned [ConfirmedScam]s will have their `id` fields set.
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
  Future<List<ConfirmedScam>> insert(
    _is.DatabaseSession session,
    List<ConfirmedScam> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ConfirmedScam>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ConfirmedScam] and returns the inserted row.
  ///
  /// The returned [ConfirmedScam] will have its `id` field set.
  Future<ConfirmedScam> insertRow(
    _is.DatabaseSession session,
    ConfirmedScam row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ConfirmedScam>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ConfirmedScam]s in the list and returns the resulting rows.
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
  /// The returned [ConfirmedScam]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConfirmedScam>> upsert(
    _is.DatabaseSession session,
    List<ConfirmedScam> rows, {
    required _is.ColumnSelections<ConfirmedScamTable> conflictColumns,
    _is.ColumnSelections<ConfirmedScamTable>? updateColumns,
    _is.WhereExpressionBuilder<ConfirmedScamTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ConfirmedScam>(
      rows,
      conflictColumns: conflictColumns(ConfirmedScam.t),
      updateColumns: updateColumns?.call(ConfirmedScam.t),
      updateWhere: updateWhere?.call(ConfirmedScam.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ConfirmedScam] and returns the resulting row.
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
  /// The returned [ConfirmedScam] will have its `id` field set.
  Future<ConfirmedScam?> upsertRow(
    _is.DatabaseSession session,
    ConfirmedScam row, {
    required _is.ColumnSelections<ConfirmedScamTable> conflictColumns,
    _is.ColumnSelections<ConfirmedScamTable>? updateColumns,
    _is.WhereExpressionBuilder<ConfirmedScamTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ConfirmedScam>(
      row,
      conflictColumns: conflictColumns(ConfirmedScam.t),
      updateColumns: updateColumns?.call(ConfirmedScam.t),
      updateWhere: updateWhere?.call(ConfirmedScam.t),
      transaction: transaction,
    );
  }

  /// Updates all [ConfirmedScam]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConfirmedScam>> update(
    _is.DatabaseSession session,
    List<ConfirmedScam> rows, {
    _is.ColumnSelections<ConfirmedScamTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ConfirmedScam>(
      rows,
      columns: columns?.call(ConfirmedScam.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ConfirmedScam]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ConfirmedScam> updateRow(
    _is.DatabaseSession session,
    ConfirmedScam row, {
    _is.ColumnSelections<ConfirmedScamTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ConfirmedScam>(
      row,
      columns: columns?.call(ConfirmedScam.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ConfirmedScam] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ConfirmedScam?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ConfirmedScamUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ConfirmedScam>(
      id,
      columnValues: columnValues(ConfirmedScam.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ConfirmedScam]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConfirmedScam>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ConfirmedScamUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ConfirmedScamTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConfirmedScamTable>? orderBy,
    _is.OrderByListBuilder<ConfirmedScamTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ConfirmedScam>(
      columnValues: columnValues(ConfirmedScam.t.updateTable),
      where: where(ConfirmedScam.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ConfirmedScam.t),
      orderByList: orderByList?.call(ConfirmedScam.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ConfirmedScam]s in the list and returns the deleted rows.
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
  Future<List<ConfirmedScam>> delete(
    _is.DatabaseSession session,
    List<ConfirmedScam> rows, {
    _is.OrderByBuilder<ConfirmedScamTable>? orderBy,
    _is.OrderByListBuilder<ConfirmedScamTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ConfirmedScam>(
      rows,
      orderBy: orderBy?.call(ConfirmedScam.t),
      orderByList: orderByList?.call(ConfirmedScam.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ConfirmedScam].
  Future<ConfirmedScam> deleteRow(
    _is.DatabaseSession session,
    ConfirmedScam row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ConfirmedScam>(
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
  Future<List<ConfirmedScam>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConfirmedScamTable> where,
    _is.OrderByBuilder<ConfirmedScamTable>? orderBy,
    _is.OrderByListBuilder<ConfirmedScamTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ConfirmedScam>(
      where: where(ConfirmedScam.t),
      orderBy: orderBy?.call(ConfirmedScam.t),
      orderByList: orderByList?.call(ConfirmedScam.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConfirmedScamTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ConfirmedScam>(
      where: where?.call(ConfirmedScam.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ConfirmedScam] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConfirmedScamTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ConfirmedScam>(
      where: where(ConfirmedScam.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

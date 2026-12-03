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

abstract class TelemetryReading
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TelemetryReading._({
    this.id,
    required this.deviceId,
    required this.recordedAt,
    required this.temperature,
    required this.stockPercent,
    required this.doorOpen,
    this.errorCode,
  });

  factory TelemetryReading({
    int? id,
    required int deviceId,
    required DateTime recordedAt,
    required double temperature,
    required int stockPercent,
    required bool doorOpen,
    String? errorCode,
  }) = _TelemetryReadingImpl;

  factory TelemetryReading.fromJson(Map<String, dynamic> jsonSerialization) {
    return TelemetryReading(
      id: jsonSerialization['id'] as int?,
      deviceId: jsonSerialization['deviceId'] as int,
      recordedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
      temperature: (jsonSerialization['temperature'] as num).toDouble(),
      stockPercent: jsonSerialization['stockPercent'] as int,
      doorOpen: _is.BoolJsonExtension.fromJson(jsonSerialization['doorOpen']),
      errorCode: jsonSerialization['errorCode'] as String?,
    );
  }

  static final t = TelemetryReadingTable();

  static const db = TelemetryReadingRepository._();

  @override
  int? id;

  int deviceId;

  DateTime recordedAt;

  double temperature;

  int stockPercent;

  bool doorOpen;

  String? errorCode;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TelemetryReading]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TelemetryReading copyWith({
    int? id,
    int? deviceId,
    DateTime? recordedAt,
    double? temperature,
    int? stockPercent,
    bool? doorOpen,
    String? errorCode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TelemetryReading',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      'recordedAt': recordedAt.toJson(),
      'temperature': temperature,
      'stockPercent': stockPercent,
      'doorOpen': doorOpen,
      if (errorCode != null) 'errorCode': errorCode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TelemetryReading',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      'recordedAt': recordedAt.toJson(),
      'temperature': temperature,
      'stockPercent': stockPercent,
      'doorOpen': doorOpen,
      if (errorCode != null) 'errorCode': errorCode,
    };
  }

  static TelemetryReadingInclude include() {
    return TelemetryReadingInclude._();
  }

  static TelemetryReadingIncludeList includeList({
    _is.WhereExpressionBuilder<TelemetryReadingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TelemetryReadingTable>? orderBy,
    _is.OrderByListBuilder<TelemetryReadingTable>? orderByList,
    TelemetryReadingInclude? include,
  }) {
    return TelemetryReadingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TelemetryReading.t),
      orderByList: orderByList?.call(TelemetryReading.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TelemetryReadingImpl extends TelemetryReading {
  _TelemetryReadingImpl({
    int? id,
    required int deviceId,
    required DateTime recordedAt,
    required double temperature,
    required int stockPercent,
    required bool doorOpen,
    String? errorCode,
  }) : super._(
         id: id,
         deviceId: deviceId,
         recordedAt: recordedAt,
         temperature: temperature,
         stockPercent: stockPercent,
         doorOpen: doorOpen,
         errorCode: errorCode,
       );

  /// Returns a shallow copy of this [TelemetryReading]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TelemetryReading copyWith({
    Object? id = _Undefined,
    int? deviceId,
    DateTime? recordedAt,
    double? temperature,
    int? stockPercent,
    bool? doorOpen,
    Object? errorCode = _Undefined,
  }) {
    return TelemetryReading(
      id: id is int? ? id : this.id,
      deviceId: deviceId ?? this.deviceId,
      recordedAt: recordedAt ?? this.recordedAt,
      temperature: temperature ?? this.temperature,
      stockPercent: stockPercent ?? this.stockPercent,
      doorOpen: doorOpen ?? this.doorOpen,
      errorCode: errorCode is String? ? errorCode : this.errorCode,
    );
  }
}

class TelemetryReadingUpdateTable
    extends _is.UpdateTable<TelemetryReadingTable> {
  TelemetryReadingUpdateTable(super.table);

  _is.ColumnValue<int, int> deviceId(int value) =>
      _is.ColumnValue(table.deviceId, value);

  _is.ColumnValue<DateTime, DateTime> recordedAt(DateTime value) =>
      _is.ColumnValue(table.recordedAt, value);

  _is.ColumnValue<double, double> temperature(double value) =>
      _is.ColumnValue(table.temperature, value);

  _is.ColumnValue<int, int> stockPercent(int value) =>
      _is.ColumnValue(table.stockPercent, value);

  _is.ColumnValue<bool, bool> doorOpen(bool value) =>
      _is.ColumnValue(table.doorOpen, value);

  _is.ColumnValue<String, String> errorCode(String? value) =>
      _is.ColumnValue(table.errorCode, value);
}

class TelemetryReadingTable extends _is.Table<int?> {
  TelemetryReadingTable({super.tableRelation})
    : super(tableName: 'telemetry_reading') {
    updateTable = TelemetryReadingUpdateTable(this);
    deviceId = _is.ColumnInt('deviceId', this);
    recordedAt = _is.ColumnDateTime('recordedAt', this);
    temperature = _is.ColumnDouble('temperature', this);
    stockPercent = _is.ColumnInt('stockPercent', this);
    doorOpen = _is.ColumnBool('doorOpen', this);
    errorCode = _is.ColumnString('errorCode', this);
  }

  late final TelemetryReadingUpdateTable updateTable;

  late final _is.ColumnInt deviceId;

  late final _is.ColumnDateTime recordedAt;

  late final _is.ColumnDouble temperature;

  late final _is.ColumnInt stockPercent;

  late final _is.ColumnBool doorOpen;

  late final _is.ColumnString errorCode;

  @override
  List<_is.Column> get columns => [
    id,
    deviceId,
    recordedAt,
    temperature,
    stockPercent,
    doorOpen,
    errorCode,
  ];
}

class TelemetryReadingInclude extends _is.IncludeObject {
  TelemetryReadingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TelemetryReading.t;
}

class TelemetryReadingIncludeList extends _is.IncludeList {
  TelemetryReadingIncludeList._({
    _is.WhereExpressionBuilder<TelemetryReadingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TelemetryReading.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TelemetryReading.t;
}

class TelemetryReadingRepository {
  const TelemetryReadingRepository._();

  /// Returns a list of [TelemetryReading]s matching the given query parameters.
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
  Future<List<TelemetryReading>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TelemetryReadingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TelemetryReadingTable>? orderBy,
    _is.OrderByListBuilder<TelemetryReadingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TelemetryReading>(
      where: where?.call(TelemetryReading.t),
      orderBy: orderBy?.call(TelemetryReading.t),
      orderByList: orderByList?.call(TelemetryReading.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TelemetryReading]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TelemetryReading.t`.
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
  _ida.Stream<List<TelemetryReading>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TelemetryReadingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TelemetryReadingTable>? orderBy,
    _is.OrderByListBuilder<TelemetryReadingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TelemetryReading>(
      where: where?.call(TelemetryReading.t),
      orderBy: orderBy?.call(TelemetryReading.t),
      orderByList: orderByList?.call(TelemetryReading.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TelemetryReading] matching the given query parameters.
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
  Future<TelemetryReading?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TelemetryReadingTable>? where,
    int? offset,
    _is.OrderByBuilder<TelemetryReadingTable>? orderBy,
    _is.OrderByListBuilder<TelemetryReadingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TelemetryReading>(
      where: where?.call(TelemetryReading.t),
      orderBy: orderBy?.call(TelemetryReading.t),
      orderByList: orderByList?.call(TelemetryReading.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TelemetryReading] by its [id] or null if no such row exists.
  Future<TelemetryReading?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TelemetryReading>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TelemetryReading]s in the list and returns the inserted rows.
  ///
  /// The returned [TelemetryReading]s will have their `id` fields set.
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
  Future<List<TelemetryReading>> insert(
    _is.DatabaseSession session,
    List<TelemetryReading> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TelemetryReading>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TelemetryReading] and returns the inserted row.
  ///
  /// The returned [TelemetryReading] will have its `id` field set.
  Future<TelemetryReading> insertRow(
    _is.DatabaseSession session,
    TelemetryReading row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TelemetryReading>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TelemetryReading]s in the list and returns the resulting rows.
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
  /// The returned [TelemetryReading]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TelemetryReading>> upsert(
    _is.DatabaseSession session,
    List<TelemetryReading> rows, {
    required _is.ColumnSelections<TelemetryReadingTable> conflictColumns,
    _is.ColumnSelections<TelemetryReadingTable>? updateColumns,
    _is.WhereExpressionBuilder<TelemetryReadingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TelemetryReading>(
      rows,
      conflictColumns: conflictColumns(TelemetryReading.t),
      updateColumns: updateColumns?.call(TelemetryReading.t),
      updateWhere: updateWhere?.call(TelemetryReading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TelemetryReading] and returns the resulting row.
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
  /// The returned [TelemetryReading] will have its `id` field set.
  Future<TelemetryReading?> upsertRow(
    _is.DatabaseSession session,
    TelemetryReading row, {
    required _is.ColumnSelections<TelemetryReadingTable> conflictColumns,
    _is.ColumnSelections<TelemetryReadingTable>? updateColumns,
    _is.WhereExpressionBuilder<TelemetryReadingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TelemetryReading>(
      row,
      conflictColumns: conflictColumns(TelemetryReading.t),
      updateColumns: updateColumns?.call(TelemetryReading.t),
      updateWhere: updateWhere?.call(TelemetryReading.t),
      transaction: transaction,
    );
  }

  /// Updates all [TelemetryReading]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TelemetryReading>> update(
    _is.DatabaseSession session,
    List<TelemetryReading> rows, {
    _is.ColumnSelections<TelemetryReadingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TelemetryReading>(
      rows,
      columns: columns?.call(TelemetryReading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TelemetryReading]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TelemetryReading> updateRow(
    _is.DatabaseSession session,
    TelemetryReading row, {
    _is.ColumnSelections<TelemetryReadingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TelemetryReading>(
      row,
      columns: columns?.call(TelemetryReading.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TelemetryReading] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TelemetryReading?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TelemetryReadingUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TelemetryReading>(
      id,
      columnValues: columnValues(TelemetryReading.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TelemetryReading]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TelemetryReading>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TelemetryReadingUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<TelemetryReadingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TelemetryReadingTable>? orderBy,
    _is.OrderByListBuilder<TelemetryReadingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TelemetryReading>(
      columnValues: columnValues(TelemetryReading.t.updateTable),
      where: where(TelemetryReading.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TelemetryReading.t),
      orderByList: orderByList?.call(TelemetryReading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TelemetryReading]s in the list and returns the deleted rows.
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
  Future<List<TelemetryReading>> delete(
    _is.DatabaseSession session,
    List<TelemetryReading> rows, {
    _is.OrderByBuilder<TelemetryReadingTable>? orderBy,
    _is.OrderByListBuilder<TelemetryReadingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TelemetryReading>(
      rows,
      orderBy: orderBy?.call(TelemetryReading.t),
      orderByList: orderByList?.call(TelemetryReading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TelemetryReading].
  Future<TelemetryReading> deleteRow(
    _is.DatabaseSession session,
    TelemetryReading row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TelemetryReading>(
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
  Future<List<TelemetryReading>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TelemetryReadingTable> where,
    _is.OrderByBuilder<TelemetryReadingTable>? orderBy,
    _is.OrderByListBuilder<TelemetryReadingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TelemetryReading>(
      where: where(TelemetryReading.t),
      orderBy: orderBy?.call(TelemetryReading.t),
      orderByList: orderByList?.call(TelemetryReading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TelemetryReadingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TelemetryReading>(
      where: where?.call(TelemetryReading.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TelemetryReading] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TelemetryReadingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TelemetryReading>(
      where: where(TelemetryReading.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

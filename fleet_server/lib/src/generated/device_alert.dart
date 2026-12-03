/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:fleet_server/src/generated/protocol.dart' as _iza6198w;
import 'package:serverpod/serverpod.dart' as _is;
import 'alert_severity.dart' as _iqxe8ntr;
import 'device.dart' as _ilo09f9g;

abstract class DeviceAlert
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DeviceAlert._({
    this.id,
    required this.deviceId,
    this.device,
    required this.code,
    required this.severity,
    required this.message,
    required this.createdAt,
    this.acknowledgedAt,
  });

  factory DeviceAlert({
    int? id,
    required int deviceId,
    _ilo09f9g.Device? device,
    required String code,
    required _iqxe8ntr.AlertSeverity severity,
    required String message,
    required DateTime createdAt,
    DateTime? acknowledgedAt,
  }) = _DeviceAlertImpl;

  factory DeviceAlert.fromJson(Map<String, dynamic> jsonSerialization) {
    return DeviceAlert(
      id: jsonSerialization['id'] as int?,
      deviceId: jsonSerialization['deviceId'] as int,
      device: jsonSerialization['device'] == null
          ? null
          : _iza6198w.Protocol().deserialize<_ilo09f9g.Device>(
              jsonSerialization['device'],
            ),
      code: jsonSerialization['code'] as String,
      severity: _iqxe8ntr.AlertSeverity.fromJson(
        (jsonSerialization['severity'] as String),
      ),
      message: jsonSerialization['message'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      acknowledgedAt: jsonSerialization['acknowledgedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['acknowledgedAt'],
            ),
    );
  }

  static final t = DeviceAlertTable();

  static const db = DeviceAlertRepository._();

  @override
  int? id;

  int deviceId;

  _ilo09f9g.Device? device;

  /// Short rule code, e.g. TEMP_HIGH. Used to avoid duplicate open alerts.
  String code;

  _iqxe8ntr.AlertSeverity severity;

  String message;

  DateTime createdAt;

  DateTime? acknowledgedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DeviceAlert]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DeviceAlert copyWith({
    int? id,
    int? deviceId,
    _ilo09f9g.Device? device = const _UndefinedDeviceAlert$device(),
    String? code,
    _iqxe8ntr.AlertSeverity? severity,
    String? message,
    DateTime? createdAt,
    DateTime? acknowledgedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DeviceAlert',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      if (device != null) 'device': device?.toJson(),
      'code': code,
      'severity': severity.toJson(),
      'message': message,
      'createdAt': createdAt.toJson(),
      if (acknowledgedAt != null) 'acknowledgedAt': acknowledgedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DeviceAlert',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      if (device != null) 'device': device?.toJsonForProtocol(),
      'code': code,
      'severity': severity.toJson(),
      'message': message,
      'createdAt': createdAt.toJson(),
      if (acknowledgedAt != null) 'acknowledgedAt': acknowledgedAt?.toJson(),
    };
  }

  static DeviceAlertInclude include({_ilo09f9g.DeviceInclude? device}) {
    return DeviceAlertInclude._(device: device);
  }

  static DeviceAlertIncludeList includeList({
    _is.WhereExpressionBuilder<DeviceAlertTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DeviceAlertTable>? orderBy,
    _is.OrderByListBuilder<DeviceAlertTable>? orderByList,
    DeviceAlertInclude? include,
  }) {
    return DeviceAlertIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DeviceAlert.t),
      orderByList: orderByList?.call(DeviceAlert.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedDeviceAlert$device extends _is.UndefinedSentinel
    implements _ilo09f9g.Device {
  const _UndefinedDeviceAlert$device();
}

class _DeviceAlertImpl extends DeviceAlert {
  _DeviceAlertImpl({
    int? id,
    required int deviceId,
    _ilo09f9g.Device? device,
    required String code,
    required _iqxe8ntr.AlertSeverity severity,
    required String message,
    required DateTime createdAt,
    DateTime? acknowledgedAt,
  }) : super._(
         id: id,
         deviceId: deviceId,
         device: device,
         code: code,
         severity: severity,
         message: message,
         createdAt: createdAt,
         acknowledgedAt: acknowledgedAt,
       );

  /// Returns a shallow copy of this [DeviceAlert]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DeviceAlert copyWith({
    Object? id = _Undefined,
    int? deviceId,
    _ilo09f9g.Device? device = const _UndefinedDeviceAlert$device(),
    String? code,
    _iqxe8ntr.AlertSeverity? severity,
    String? message,
    DateTime? createdAt,
    DateTime? acknowledgedAt = const _is.$UndefinedDateTime(),
  }) {
    return DeviceAlert(
      id: id is int? ? id : this.id,
      deviceId: deviceId ?? this.deviceId,
      device: device is _is.UndefinedSentinel
          ? this.device?.copyWith()
          : device,
      code: code ?? this.code,
      severity: severity ?? this.severity,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      acknowledgedAt: acknowledgedAt is _is.UndefinedSentinel
          ? this.acknowledgedAt
          : acknowledgedAt,
    );
  }
}

class DeviceAlertUpdateTable extends _is.UpdateTable<DeviceAlertTable> {
  DeviceAlertUpdateTable(super.table);

  _is.ColumnValue<int, int> deviceId(int value) =>
      _is.ColumnValue(table.deviceId, value);

  _is.ColumnValue<String, String> code(String value) =>
      _is.ColumnValue(table.code, value);

  _is.ColumnValue<_iqxe8ntr.AlertSeverity, _iqxe8ntr.AlertSeverity> severity(
    _iqxe8ntr.AlertSeverity value,
  ) => _is.ColumnValue(table.severity, value);

  _is.ColumnValue<String, String> message(String value) =>
      _is.ColumnValue(table.message, value);

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(table.createdAt, value);

  _is.ColumnValue<DateTime, DateTime> acknowledgedAt(DateTime? value) =>
      _is.ColumnValue(table.acknowledgedAt, value);
}

class DeviceAlertTable extends _is.Table<int?> {
  DeviceAlertTable({super.tableRelation}) : super(tableName: 'device_alert') {
    updateTable = DeviceAlertUpdateTable(this);
    deviceId = _is.ColumnInt('deviceId', this);
    code = _is.ColumnString('code', this);
    severity = _is.ColumnEnum('severity', this, _is.EnumSerialization.byName);
    message = _is.ColumnString('message', this);
    createdAt = _is.ColumnDateTime('createdAt', this);
    acknowledgedAt = _is.ColumnDateTime('acknowledgedAt', this);
  }

  late final DeviceAlertUpdateTable updateTable;

  late final _is.ColumnInt deviceId;

  _ilo09f9g.DeviceTable? _device;

  /// Short rule code, e.g. TEMP_HIGH. Used to avoid duplicate open alerts.
  late final _is.ColumnString code;

  late final _is.ColumnEnum<_iqxe8ntr.AlertSeverity> severity;

  late final _is.ColumnString message;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime acknowledgedAt;

  _ilo09f9g.DeviceTable get device {
    if (_device != null) return _device!;
    _device = _is.createRelationTable(
      relationFieldName: 'device',
      field: DeviceAlert.t.deviceId,
      foreignField: _ilo09f9g.Device.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ilo09f9g.DeviceTable(tableRelation: foreignTableRelation),
    );
    return _device!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    deviceId,
    code,
    severity,
    message,
    createdAt,
    acknowledgedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'device') {
      return device;
    }
    return null;
  }
}

class DeviceAlertInclude extends _is.IncludeObject {
  DeviceAlertInclude._({_ilo09f9g.DeviceInclude? device}) {
    _device = device;
  }

  _ilo09f9g.DeviceInclude? _device;

  @override
  Map<String, _is.Include?> get includes => {'device': _device};

  @override
  _is.Table<int?> get table => DeviceAlert.t;
}

class DeviceAlertIncludeList extends _is.IncludeList {
  DeviceAlertIncludeList._({
    _is.WhereExpressionBuilder<DeviceAlertTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DeviceAlert.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DeviceAlert.t;
}

class DeviceAlertRepository {
  const DeviceAlertRepository._();

  final attachRow = const DeviceAlertAttachRowRepository._();

  /// Returns a list of [DeviceAlert]s matching the given query parameters.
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
  Future<List<DeviceAlert>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DeviceAlertTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DeviceAlertTable>? orderBy,
    _is.OrderByListBuilder<DeviceAlertTable>? orderByList,
    _is.Transaction? transaction,
    DeviceAlertInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DeviceAlert>(
      where: where?.call(DeviceAlert.t),
      orderBy: orderBy?.call(DeviceAlert.t),
      orderByList: orderByList?.call(DeviceAlert.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DeviceAlert]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DeviceAlert.t`.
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
  _ida.Stream<List<DeviceAlert>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DeviceAlertTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DeviceAlertTable>? orderBy,
    _is.OrderByListBuilder<DeviceAlertTable>? orderByList,
    DeviceAlertInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DeviceAlert>(
      where: where?.call(DeviceAlert.t),
      orderBy: orderBy?.call(DeviceAlert.t),
      orderByList: orderByList?.call(DeviceAlert.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DeviceAlert] matching the given query parameters.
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
  Future<DeviceAlert?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DeviceAlertTable>? where,
    int? offset,
    _is.OrderByBuilder<DeviceAlertTable>? orderBy,
    _is.OrderByListBuilder<DeviceAlertTable>? orderByList,
    _is.Transaction? transaction,
    DeviceAlertInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DeviceAlert>(
      where: where?.call(DeviceAlert.t),
      orderBy: orderBy?.call(DeviceAlert.t),
      orderByList: orderByList?.call(DeviceAlert.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DeviceAlert] by its [id] or null if no such row exists.
  Future<DeviceAlert?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    DeviceAlertInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DeviceAlert>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DeviceAlert]s in the list and returns the inserted rows.
  ///
  /// The returned [DeviceAlert]s will have their `id` fields set.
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
  Future<List<DeviceAlert>> insert(
    _is.DatabaseSession session,
    List<DeviceAlert> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DeviceAlert>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DeviceAlert] and returns the inserted row.
  ///
  /// The returned [DeviceAlert] will have its `id` field set.
  Future<DeviceAlert> insertRow(
    _is.DatabaseSession session,
    DeviceAlert row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DeviceAlert>(row, transaction: transaction);
  }

  /// Upserts all [DeviceAlert]s in the list and returns the resulting rows.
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
  /// The returned [DeviceAlert]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DeviceAlert>> upsert(
    _is.DatabaseSession session,
    List<DeviceAlert> rows, {
    required _is.ColumnSelections<DeviceAlertTable> conflictColumns,
    _is.ColumnSelections<DeviceAlertTable>? updateColumns,
    _is.WhereExpressionBuilder<DeviceAlertTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DeviceAlert>(
      rows,
      conflictColumns: conflictColumns(DeviceAlert.t),
      updateColumns: updateColumns?.call(DeviceAlert.t),
      updateWhere: updateWhere?.call(DeviceAlert.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DeviceAlert] and returns the resulting row.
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
  /// The returned [DeviceAlert] will have its `id` field set.
  Future<DeviceAlert?> upsertRow(
    _is.DatabaseSession session,
    DeviceAlert row, {
    required _is.ColumnSelections<DeviceAlertTable> conflictColumns,
    _is.ColumnSelections<DeviceAlertTable>? updateColumns,
    _is.WhereExpressionBuilder<DeviceAlertTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DeviceAlert>(
      row,
      conflictColumns: conflictColumns(DeviceAlert.t),
      updateColumns: updateColumns?.call(DeviceAlert.t),
      updateWhere: updateWhere?.call(DeviceAlert.t),
      transaction: transaction,
    );
  }

  /// Updates all [DeviceAlert]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DeviceAlert>> update(
    _is.DatabaseSession session,
    List<DeviceAlert> rows, {
    _is.ColumnSelections<DeviceAlertTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DeviceAlert>(
      rows,
      columns: columns?.call(DeviceAlert.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DeviceAlert]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DeviceAlert> updateRow(
    _is.DatabaseSession session,
    DeviceAlert row, {
    _is.ColumnSelections<DeviceAlertTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DeviceAlert>(
      row,
      columns: columns?.call(DeviceAlert.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DeviceAlert] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DeviceAlert?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DeviceAlertUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DeviceAlert>(
      id,
      columnValues: columnValues(DeviceAlert.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DeviceAlert]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DeviceAlert>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DeviceAlertUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DeviceAlertTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DeviceAlertTable>? orderBy,
    _is.OrderByListBuilder<DeviceAlertTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DeviceAlert>(
      columnValues: columnValues(DeviceAlert.t.updateTable),
      where: where(DeviceAlert.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DeviceAlert.t),
      orderByList: orderByList?.call(DeviceAlert.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DeviceAlert]s in the list and returns the deleted rows.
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
  Future<List<DeviceAlert>> delete(
    _is.DatabaseSession session,
    List<DeviceAlert> rows, {
    _is.OrderByBuilder<DeviceAlertTable>? orderBy,
    _is.OrderByListBuilder<DeviceAlertTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DeviceAlert>(
      rows,
      orderBy: orderBy?.call(DeviceAlert.t),
      orderByList: orderByList?.call(DeviceAlert.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DeviceAlert].
  Future<DeviceAlert> deleteRow(
    _is.DatabaseSession session,
    DeviceAlert row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DeviceAlert>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DeviceAlert>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DeviceAlertTable> where,
    _is.OrderByBuilder<DeviceAlertTable>? orderBy,
    _is.OrderByListBuilder<DeviceAlertTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DeviceAlert>(
      where: where(DeviceAlert.t),
      orderBy: orderBy?.call(DeviceAlert.t),
      orderByList: orderByList?.call(DeviceAlert.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DeviceAlertTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DeviceAlert>(
      where: where?.call(DeviceAlert.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DeviceAlert] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DeviceAlertTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DeviceAlert>(
      where: where(DeviceAlert.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class DeviceAlertAttachRowRepository {
  const DeviceAlertAttachRowRepository._();

  /// Creates a relation between the given [DeviceAlert] and [Device]
  /// by setting the [DeviceAlert]'s foreign key `deviceId` to refer to the [Device].
  Future<void> device(
    _is.DatabaseSession session,
    DeviceAlert deviceAlert,
    _ilo09f9g.Device device, {
    _is.Transaction? transaction,
  }) async {
    if (deviceAlert.id == null) {
      throw ArgumentError.notNull('deviceAlert.id');
    }
    if (device.id == null) {
      throw ArgumentError.notNull('device.id');
    }

    var $deviceAlert = deviceAlert.copyWith(deviceId: device.id);
    await session.db.updateRow<DeviceAlert>(
      $deviceAlert,
      columns: [DeviceAlert.t.deviceId],
      transaction: transaction,
    );
  }
}

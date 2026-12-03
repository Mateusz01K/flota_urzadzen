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
import 'device_status.dart' as _itelkmrb;

abstract class Device implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Device._({
    this.id,
    required this.serialNumber,
    required this.name,
    required this.location,
    required this.firmwareVersion,
    required this.status,
    this.lastSeenAt,
    this.temperature,
    this.stockPercent,
    required this.doorOpen,
    this.errorCode,
    required this.minTemperature,
    required this.maxTemperature,
    this.apiKeyHash,
  });

  factory Device({
    int? id,
    required String serialNumber,
    required String name,
    required String location,
    required String firmwareVersion,
    required _itelkmrb.DeviceStatus status,
    DateTime? lastSeenAt,
    double? temperature,
    int? stockPercent,
    required bool doorOpen,
    String? errorCode,
    required double minTemperature,
    required double maxTemperature,
    String? apiKeyHash,
  }) = _DeviceImpl;

  factory Device.fromJson(Map<String, dynamic> jsonSerialization) {
    return Device(
      id: jsonSerialization['id'] as int?,
      serialNumber: jsonSerialization['serialNumber'] as String,
      name: jsonSerialization['name'] as String,
      location: jsonSerialization['location'] as String,
      firmwareVersion: jsonSerialization['firmwareVersion'] as String,
      status: _itelkmrb.DeviceStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      lastSeenAt: jsonSerialization['lastSeenAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['lastSeenAt']),
      temperature: (jsonSerialization['temperature'] as num?)?.toDouble(),
      stockPercent: jsonSerialization['stockPercent'] as int?,
      doorOpen: _is.BoolJsonExtension.fromJson(jsonSerialization['doorOpen']),
      errorCode: jsonSerialization['errorCode'] as String?,
      minTemperature: (jsonSerialization['minTemperature'] as num).toDouble(),
      maxTemperature: (jsonSerialization['maxTemperature'] as num).toDouble(),
      apiKeyHash: jsonSerialization['apiKeyHash'] as String?,
    );
  }

  static final t = DeviceTable();

  static const db = DeviceRepository._();

  @override
  int? id;

  /// Serial number given at the factory, e.g. AUT-001.
  String serialNumber;

  String name;

  String location;

  String firmwareVersion;

  _itelkmrb.DeviceStatus status;

  DateTime? lastSeenAt;

  double? temperature;

  int? stockPercent;

  bool doorOpen;

  String? errorCode;

  /// Allowed temperature range inside the device (°C).
  double minTemperature;

  double maxTemperature;

  /// SHA-256 hash of the device key. The key itself is never stored.
  /// A serverOnly field must be nullable (the app never receives it).
  String? apiKeyHash;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Device]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Device copyWith({
    int? id,
    String? serialNumber,
    String? name,
    String? location,
    String? firmwareVersion,
    _itelkmrb.DeviceStatus? status,
    DateTime? lastSeenAt = const _is.$UndefinedDateTime(),
    double? temperature,
    int? stockPercent,
    bool? doorOpen,
    String? errorCode,
    double? minTemperature,
    double? maxTemperature,
    String? apiKeyHash,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Device',
      if (id != null) 'id': id,
      'serialNumber': serialNumber,
      'name': name,
      'location': location,
      'firmwareVersion': firmwareVersion,
      'status': status.toJson(),
      if (lastSeenAt != null) 'lastSeenAt': lastSeenAt?.toJson(),
      if (temperature != null) 'temperature': temperature,
      if (stockPercent != null) 'stockPercent': stockPercent,
      'doorOpen': doorOpen,
      if (errorCode != null) 'errorCode': errorCode,
      'minTemperature': minTemperature,
      'maxTemperature': maxTemperature,
      if (apiKeyHash != null) 'apiKeyHash': apiKeyHash,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Device',
      if (id != null) 'id': id,
      'serialNumber': serialNumber,
      'name': name,
      'location': location,
      'firmwareVersion': firmwareVersion,
      'status': status.toJson(),
      if (lastSeenAt != null) 'lastSeenAt': lastSeenAt?.toJson(),
      if (temperature != null) 'temperature': temperature,
      if (stockPercent != null) 'stockPercent': stockPercent,
      'doorOpen': doorOpen,
      if (errorCode != null) 'errorCode': errorCode,
      'minTemperature': minTemperature,
      'maxTemperature': maxTemperature,
    };
  }

  static DeviceInclude include() {
    return DeviceInclude._();
  }

  static DeviceIncludeList includeList({
    _is.WhereExpressionBuilder<DeviceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DeviceTable>? orderBy,
    _is.OrderByListBuilder<DeviceTable>? orderByList,
    DeviceInclude? include,
  }) {
    return DeviceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Device.t),
      orderByList: orderByList?.call(Device.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DeviceImpl extends Device {
  _DeviceImpl({
    int? id,
    required String serialNumber,
    required String name,
    required String location,
    required String firmwareVersion,
    required _itelkmrb.DeviceStatus status,
    DateTime? lastSeenAt,
    double? temperature,
    int? stockPercent,
    required bool doorOpen,
    String? errorCode,
    required double minTemperature,
    required double maxTemperature,
    String? apiKeyHash,
  }) : super._(
         id: id,
         serialNumber: serialNumber,
         name: name,
         location: location,
         firmwareVersion: firmwareVersion,
         status: status,
         lastSeenAt: lastSeenAt,
         temperature: temperature,
         stockPercent: stockPercent,
         doorOpen: doorOpen,
         errorCode: errorCode,
         minTemperature: minTemperature,
         maxTemperature: maxTemperature,
         apiKeyHash: apiKeyHash,
       );

  /// Returns a shallow copy of this [Device]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Device copyWith({
    Object? id = _Undefined,
    String? serialNumber,
    String? name,
    String? location,
    String? firmwareVersion,
    _itelkmrb.DeviceStatus? status,
    DateTime? lastSeenAt = const _is.$UndefinedDateTime(),
    Object? temperature = _Undefined,
    Object? stockPercent = _Undefined,
    bool? doorOpen,
    Object? errorCode = _Undefined,
    double? minTemperature,
    double? maxTemperature,
    Object? apiKeyHash = _Undefined,
  }) {
    return Device(
      id: id is int? ? id : this.id,
      serialNumber: serialNumber ?? this.serialNumber,
      name: name ?? this.name,
      location: location ?? this.location,
      firmwareVersion: firmwareVersion ?? this.firmwareVersion,
      status: status ?? this.status,
      lastSeenAt: lastSeenAt is _is.UndefinedSentinel
          ? this.lastSeenAt
          : lastSeenAt,
      temperature: temperature is double? ? temperature : this.temperature,
      stockPercent: stockPercent is int? ? stockPercent : this.stockPercent,
      doorOpen: doorOpen ?? this.doorOpen,
      errorCode: errorCode is String? ? errorCode : this.errorCode,
      minTemperature: minTemperature ?? this.minTemperature,
      maxTemperature: maxTemperature ?? this.maxTemperature,
      apiKeyHash: apiKeyHash is String? ? apiKeyHash : this.apiKeyHash,
    );
  }
}

class DeviceUpdateTable extends _is.UpdateTable<DeviceTable> {
  DeviceUpdateTable(super.table);

  _is.ColumnValue<String, String> serialNumber(String value) =>
      _is.ColumnValue(table.serialNumber, value);

  _is.ColumnValue<String, String> name(String value) =>
      _is.ColumnValue(table.name, value);

  _is.ColumnValue<String, String> location(String value) =>
      _is.ColumnValue(table.location, value);

  _is.ColumnValue<String, String> firmwareVersion(String value) =>
      _is.ColumnValue(table.firmwareVersion, value);

  _is.ColumnValue<_itelkmrb.DeviceStatus, _itelkmrb.DeviceStatus> status(
    _itelkmrb.DeviceStatus value,
  ) => _is.ColumnValue(table.status, value);

  _is.ColumnValue<DateTime, DateTime> lastSeenAt(DateTime? value) =>
      _is.ColumnValue(table.lastSeenAt, value);

  _is.ColumnValue<double, double> temperature(double? value) =>
      _is.ColumnValue(table.temperature, value);

  _is.ColumnValue<int, int> stockPercent(int? value) =>
      _is.ColumnValue(table.stockPercent, value);

  _is.ColumnValue<bool, bool> doorOpen(bool value) =>
      _is.ColumnValue(table.doorOpen, value);

  _is.ColumnValue<String, String> errorCode(String? value) =>
      _is.ColumnValue(table.errorCode, value);

  _is.ColumnValue<double, double> minTemperature(double value) =>
      _is.ColumnValue(table.minTemperature, value);

  _is.ColumnValue<double, double> maxTemperature(double value) =>
      _is.ColumnValue(table.maxTemperature, value);

  _is.ColumnValue<String, String> apiKeyHash(String? value) =>
      _is.ColumnValue(table.apiKeyHash, value);
}

class DeviceTable extends _is.Table<int?> {
  DeviceTable({super.tableRelation}) : super(tableName: 'device') {
    updateTable = DeviceUpdateTable(this);
    serialNumber = _is.ColumnString('serialNumber', this);
    name = _is.ColumnString('name', this);
    location = _is.ColumnString('location', this);
    firmwareVersion = _is.ColumnString('firmwareVersion', this);
    status = _is.ColumnEnum('status', this, _is.EnumSerialization.byName);
    lastSeenAt = _is.ColumnDateTime('lastSeenAt', this);
    temperature = _is.ColumnDouble('temperature', this);
    stockPercent = _is.ColumnInt('stockPercent', this);
    doorOpen = _is.ColumnBool('doorOpen', this);
    errorCode = _is.ColumnString('errorCode', this);
    minTemperature = _is.ColumnDouble('minTemperature', this);
    maxTemperature = _is.ColumnDouble('maxTemperature', this);
    apiKeyHash = _is.ColumnString('apiKeyHash', this);
  }

  late final DeviceUpdateTable updateTable;

  /// Serial number given at the factory, e.g. AUT-001.
  late final _is.ColumnString serialNumber;

  late final _is.ColumnString name;

  late final _is.ColumnString location;

  late final _is.ColumnString firmwareVersion;

  late final _is.ColumnEnum<_itelkmrb.DeviceStatus> status;

  late final _is.ColumnDateTime lastSeenAt;

  late final _is.ColumnDouble temperature;

  late final _is.ColumnInt stockPercent;

  late final _is.ColumnBool doorOpen;

  late final _is.ColumnString errorCode;

  /// Allowed temperature range inside the device (°C).
  late final _is.ColumnDouble minTemperature;

  late final _is.ColumnDouble maxTemperature;

  /// SHA-256 hash of the device key. The key itself is never stored.
  /// A serverOnly field must be nullable (the app never receives it).
  late final _is.ColumnString apiKeyHash;

  @override
  List<_is.Column> get columns => [
    id,
    serialNumber,
    name,
    location,
    firmwareVersion,
    status,
    lastSeenAt,
    temperature,
    stockPercent,
    doorOpen,
    errorCode,
    minTemperature,
    maxTemperature,
    apiKeyHash,
  ];
}

class DeviceInclude extends _is.IncludeObject {
  DeviceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Device.t;
}

class DeviceIncludeList extends _is.IncludeList {
  DeviceIncludeList._({
    _is.WhereExpressionBuilder<DeviceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Device.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Device.t;
}

class DeviceRepository {
  const DeviceRepository._();

  /// Returns a list of [Device]s matching the given query parameters.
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
  Future<List<Device>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DeviceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DeviceTable>? orderBy,
    _is.OrderByListBuilder<DeviceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Device>(
      where: where?.call(Device.t),
      orderBy: orderBy?.call(Device.t),
      orderByList: orderByList?.call(Device.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Device]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Device.t`.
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
  _ida.Stream<List<Device>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DeviceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DeviceTable>? orderBy,
    _is.OrderByListBuilder<DeviceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Device>(
      where: where?.call(Device.t),
      orderBy: orderBy?.call(Device.t),
      orderByList: orderByList?.call(Device.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Device] matching the given query parameters.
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
  Future<Device?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DeviceTable>? where,
    int? offset,
    _is.OrderByBuilder<DeviceTable>? orderBy,
    _is.OrderByListBuilder<DeviceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Device>(
      where: where?.call(Device.t),
      orderBy: orderBy?.call(Device.t),
      orderByList: orderByList?.call(Device.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Device] by its [id] or null if no such row exists.
  Future<Device?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Device>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Device]s in the list and returns the inserted rows.
  ///
  /// The returned [Device]s will have their `id` fields set.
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
  Future<List<Device>> insert(
    _is.DatabaseSession session,
    List<Device> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Device>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Device] and returns the inserted row.
  ///
  /// The returned [Device] will have its `id` field set.
  Future<Device> insertRow(
    _is.DatabaseSession session,
    Device row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Device>(row, transaction: transaction);
  }

  /// Upserts all [Device]s in the list and returns the resulting rows.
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
  /// The returned [Device]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Device>> upsert(
    _is.DatabaseSession session,
    List<Device> rows, {
    required _is.ColumnSelections<DeviceTable> conflictColumns,
    _is.ColumnSelections<DeviceTable>? updateColumns,
    _is.WhereExpressionBuilder<DeviceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Device>(
      rows,
      conflictColumns: conflictColumns(Device.t),
      updateColumns: updateColumns?.call(Device.t),
      updateWhere: updateWhere?.call(Device.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Device] and returns the resulting row.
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
  /// The returned [Device] will have its `id` field set.
  Future<Device?> upsertRow(
    _is.DatabaseSession session,
    Device row, {
    required _is.ColumnSelections<DeviceTable> conflictColumns,
    _is.ColumnSelections<DeviceTable>? updateColumns,
    _is.WhereExpressionBuilder<DeviceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Device>(
      row,
      conflictColumns: conflictColumns(Device.t),
      updateColumns: updateColumns?.call(Device.t),
      updateWhere: updateWhere?.call(Device.t),
      transaction: transaction,
    );
  }

  /// Updates all [Device]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Device>> update(
    _is.DatabaseSession session,
    List<Device> rows, {
    _is.ColumnSelections<DeviceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Device>(
      rows,
      columns: columns?.call(Device.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Device]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Device> updateRow(
    _is.DatabaseSession session,
    Device row, {
    _is.ColumnSelections<DeviceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Device>(
      row,
      columns: columns?.call(Device.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Device] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Device?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DeviceUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Device>(
      id,
      columnValues: columnValues(Device.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Device]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Device>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DeviceUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DeviceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DeviceTable>? orderBy,
    _is.OrderByListBuilder<DeviceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Device>(
      columnValues: columnValues(Device.t.updateTable),
      where: where(Device.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Device.t),
      orderByList: orderByList?.call(Device.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Device]s in the list and returns the deleted rows.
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
  Future<List<Device>> delete(
    _is.DatabaseSession session,
    List<Device> rows, {
    _is.OrderByBuilder<DeviceTable>? orderBy,
    _is.OrderByListBuilder<DeviceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Device>(
      rows,
      orderBy: orderBy?.call(Device.t),
      orderByList: orderByList?.call(Device.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Device].
  Future<Device> deleteRow(
    _is.DatabaseSession session,
    Device row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Device>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Device>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DeviceTable> where,
    _is.OrderByBuilder<DeviceTable>? orderBy,
    _is.OrderByListBuilder<DeviceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Device>(
      where: where(Device.t),
      orderBy: orderBy?.call(Device.t),
      orderByList: orderByList?.call(Device.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DeviceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Device>(
      where: where?.call(Device.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Device] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DeviceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Device>(
      where: where(Device.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

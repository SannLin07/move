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
import 'package:serverpod/serverpod.dart' as _is;

abstract class OrganizationSettings
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  OrganizationSettings._({
    this.id,
    required this.organizationId,
    required this.planningTimezone,
    required this.memberInfoVisible,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OrganizationSettings({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required String planningTimezone,
    required bool memberInfoVisible,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _OrganizationSettingsImpl;

  factory OrganizationSettings.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return OrganizationSettings(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      organizationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['organizationId'],
      ),
      planningTimezone: jsonSerialization['planningTimezone'] as String,
      memberInfoVisible: _is.BoolJsonExtension.fromJson(
        jsonSerialization['memberInfoVisible'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = OrganizationSettingsTable();

  static const db = OrganizationSettingsRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue organizationId;

  String planningTimezone;

  bool memberInfoVisible;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [OrganizationSettings]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  OrganizationSettings copyWith({
    _is.UuidValue? id,
    _is.UuidValue? organizationId,
    String? planningTimezone,
    bool? memberInfoVisible,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrganizationSettings',
      if (id != null) 'id': id?.toJson(),
      'organizationId': organizationId.toJson(),
      'planningTimezone': planningTimezone,
      'memberInfoVisible': memberInfoVisible,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static OrganizationSettingsInclude include() {
    return OrganizationSettingsInclude._();
  }

  static OrganizationSettingsIncludeList includeList({
    _is.WhereExpressionBuilder<OrganizationSettingsTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganizationSettingsTable>? orderBy,
    _is.OrderByListBuilder<OrganizationSettingsTable>? orderByList,
    OrganizationSettingsInclude? include,
  }) {
    return OrganizationSettingsIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OrganizationSettings.t),
      orderByList: orderByList?.call(OrganizationSettings.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OrganizationSettingsImpl extends OrganizationSettings {
  _OrganizationSettingsImpl({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required String planningTimezone,
    required bool memberInfoVisible,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         organizationId: organizationId,
         planningTimezone: planningTimezone,
         memberInfoVisible: memberInfoVisible,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [OrganizationSettings]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  OrganizationSettings copyWith({
    Object? id = _Undefined,
    _is.UuidValue? organizationId,
    String? planningTimezone,
    bool? memberInfoVisible,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrganizationSettings(
      id: id is _is.UuidValue? ? id : this.id,
      organizationId: organizationId ?? this.organizationId,
      planningTimezone: planningTimezone ?? this.planningTimezone,
      memberInfoVisible: memberInfoVisible ?? this.memberInfoVisible,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class OrganizationSettingsUpdateTable
    extends _is.UpdateTable<OrganizationSettingsTable> {
  OrganizationSettingsUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> organizationId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.organizationId, value);

  _is.ColumnValue<String, String> planningTimezone(String value) =>
      _is.ColumnValue(table.planningTimezone, value);

  _is.ColumnValue<bool, bool> memberInfoVisible(bool value) =>
      _is.ColumnValue(table.memberInfoVisible, value);

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(table.createdAt, value);

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(table.updatedAt, value);
}

class OrganizationSettingsTable extends _is.Table<_is.UuidValue?> {
  OrganizationSettingsTable({super.tableRelation})
    : super(tableName: 'move_organization_settings') {
    updateTable = OrganizationSettingsUpdateTable(this);
    organizationId = _is.ColumnUuid('organizationId', this);
    planningTimezone = _is.ColumnString('planningTimezone', this);
    memberInfoVisible = _is.ColumnBool('memberInfoVisible', this);
    createdAt = _is.ColumnDateTime('createdAt', this);
    updatedAt = _is.ColumnDateTime('updatedAt', this);
  }

  late final OrganizationSettingsUpdateTable updateTable;

  late final _is.ColumnUuid organizationId;

  late final _is.ColumnString planningTimezone;

  late final _is.ColumnBool memberInfoVisible;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    organizationId,
    planningTimezone,
    memberInfoVisible,
    createdAt,
    updatedAt,
  ];
}

class OrganizationSettingsInclude extends _is.IncludeObject {
  OrganizationSettingsInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => OrganizationSettings.t;
}

class OrganizationSettingsIncludeList extends _is.IncludeList {
  OrganizationSettingsIncludeList._({
    _is.WhereExpressionBuilder<OrganizationSettingsTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(OrganizationSettings.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => OrganizationSettings.t;
}

class OrganizationSettingsRepository {
  const OrganizationSettingsRepository._();

  /// Returns a list of [OrganizationSettings]s matching the given query parameters.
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
  Future<List<OrganizationSettings>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganizationSettingsTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganizationSettingsTable>? orderBy,
    _is.OrderByListBuilder<OrganizationSettingsTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<OrganizationSettings>(
      where: where?.call(OrganizationSettings.t),
      orderBy: orderBy?.call(OrganizationSettings.t),
      orderByList: orderByList?.call(OrganizationSettings.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [OrganizationSettings] matching the given query parameters.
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
  Future<OrganizationSettings?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganizationSettingsTable>? where,
    int? offset,
    _is.OrderByBuilder<OrganizationSettingsTable>? orderBy,
    _is.OrderByListBuilder<OrganizationSettingsTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<OrganizationSettings>(
      where: where?.call(OrganizationSettings.t),
      orderBy: orderBy?.call(OrganizationSettings.t),
      orderByList: orderByList?.call(OrganizationSettings.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [OrganizationSettings] by its [id] or null if no such row exists.
  Future<OrganizationSettings?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<OrganizationSettings>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [OrganizationSettings]s in the list and returns the inserted rows.
  ///
  /// The returned [OrganizationSettings]s will have their `id` fields set.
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
  Future<List<OrganizationSettings>> insert(
    _is.DatabaseSession session,
    List<OrganizationSettings> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<OrganizationSettings>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [OrganizationSettings] and returns the inserted row.
  ///
  /// The returned [OrganizationSettings] will have its `id` field set.
  Future<OrganizationSettings> insertRow(
    _is.DatabaseSession session,
    OrganizationSettings row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<OrganizationSettings>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [OrganizationSettings]s in the list and returns the resulting rows.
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
  /// The returned [OrganizationSettings]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganizationSettings>> upsert(
    _is.DatabaseSession session,
    List<OrganizationSettings> rows, {
    required _is.ColumnSelections<OrganizationSettingsTable> conflictColumns,
    _is.ColumnSelections<OrganizationSettingsTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganizationSettingsTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<OrganizationSettings>(
      rows,
      conflictColumns: conflictColumns(OrganizationSettings.t),
      updateColumns: updateColumns?.call(OrganizationSettings.t),
      updateWhere: updateWhere?.call(OrganizationSettings.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [OrganizationSettings] and returns the resulting row.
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
  /// The returned [OrganizationSettings] will have its `id` field set.
  Future<OrganizationSettings?> upsertRow(
    _is.DatabaseSession session,
    OrganizationSettings row, {
    required _is.ColumnSelections<OrganizationSettingsTable> conflictColumns,
    _is.ColumnSelections<OrganizationSettingsTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganizationSettingsTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<OrganizationSettings>(
      row,
      conflictColumns: conflictColumns(OrganizationSettings.t),
      updateColumns: updateColumns?.call(OrganizationSettings.t),
      updateWhere: updateWhere?.call(OrganizationSettings.t),
      transaction: transaction,
    );
  }

  /// Updates all [OrganizationSettings]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganizationSettings>> update(
    _is.DatabaseSession session,
    List<OrganizationSettings> rows, {
    _is.ColumnSelections<OrganizationSettingsTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<OrganizationSettings>(
      rows,
      columns: columns?.call(OrganizationSettings.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [OrganizationSettings]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<OrganizationSettings> updateRow(
    _is.DatabaseSession session,
    OrganizationSettings row, {
    _is.ColumnSelections<OrganizationSettingsTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<OrganizationSettings>(
      row,
      columns: columns?.call(OrganizationSettings.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OrganizationSettings] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<OrganizationSettings?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<OrganizationSettingsUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<OrganizationSettings>(
      id,
      columnValues: columnValues(OrganizationSettings.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [OrganizationSettings]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganizationSettings>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OrganizationSettingsUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<OrganizationSettingsTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganizationSettingsTable>? orderBy,
    _is.OrderByListBuilder<OrganizationSettingsTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<OrganizationSettings>(
      columnValues: columnValues(OrganizationSettings.t.updateTable),
      where: where(OrganizationSettings.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OrganizationSettings.t),
      orderByList: orderByList?.call(OrganizationSettings.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [OrganizationSettings]s in the list and returns the deleted rows.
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
  Future<List<OrganizationSettings>> delete(
    _is.DatabaseSession session,
    List<OrganizationSettings> rows, {
    _is.OrderByBuilder<OrganizationSettingsTable>? orderBy,
    _is.OrderByListBuilder<OrganizationSettingsTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<OrganizationSettings>(
      rows,
      orderBy: orderBy?.call(OrganizationSettings.t),
      orderByList: orderByList?.call(OrganizationSettings.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [OrganizationSettings].
  Future<OrganizationSettings> deleteRow(
    _is.DatabaseSession session,
    OrganizationSettings row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<OrganizationSettings>(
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
  Future<List<OrganizationSettings>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganizationSettingsTable> where,
    _is.OrderByBuilder<OrganizationSettingsTable>? orderBy,
    _is.OrderByListBuilder<OrganizationSettingsTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<OrganizationSettings>(
      where: where(OrganizationSettings.t),
      orderBy: orderBy?.call(OrganizationSettings.t),
      orderByList: orderByList?.call(OrganizationSettings.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganizationSettingsTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<OrganizationSettings>(
      where: where?.call(OrganizationSettings.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [OrganizationSettings] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganizationSettingsTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<OrganizationSettings>(
      where: where(OrganizationSettings.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

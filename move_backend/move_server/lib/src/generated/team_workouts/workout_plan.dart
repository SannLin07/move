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

abstract class WorkoutPlan
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  WorkoutPlan._({
    this.id,
    required this.organizationId,
    this.authorMembershipId,
    required this.title,
    required this.version,
    required this.archived,
    required this.updatedAt,
  });

  factory WorkoutPlan({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    _is.UuidValue? authorMembershipId,
    required String title,
    required int version,
    required bool archived,
    required DateTime updatedAt,
  }) = _WorkoutPlanImpl;

  factory WorkoutPlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return WorkoutPlan(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      organizationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['organizationId'],
      ),
      authorMembershipId: jsonSerialization['authorMembershipId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['authorMembershipId'],
            ),
      title: jsonSerialization['title'] as String,
      version: jsonSerialization['version'] as int,
      archived: _is.BoolJsonExtension.fromJson(jsonSerialization['archived']),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = WorkoutPlanTable();

  static const db = WorkoutPlanRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue organizationId;

  _is.UuidValue? authorMembershipId;

  String title;

  int version;

  bool archived;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [WorkoutPlan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  WorkoutPlan copyWith({
    _is.UuidValue? id,
    _is.UuidValue? organizationId,
    _is.UuidValue? authorMembershipId,
    String? title,
    int? version,
    bool? archived,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WorkoutPlan',
      if (id != null) 'id': id?.toJson(),
      'organizationId': organizationId.toJson(),
      if (authorMembershipId != null)
        'authorMembershipId': authorMembershipId?.toJson(),
      'title': title,
      'version': version,
      'archived': archived,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static WorkoutPlanInclude include() {
    return WorkoutPlanInclude._();
  }

  static WorkoutPlanIncludeList includeList({
    _is.WhereExpressionBuilder<WorkoutPlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutPlanTable>? orderBy,
    _is.OrderByListBuilder<WorkoutPlanTable>? orderByList,
    WorkoutPlanInclude? include,
  }) {
    return WorkoutPlanIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WorkoutPlan.t),
      orderByList: orderByList?.call(WorkoutPlan.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkoutPlanImpl extends WorkoutPlan {
  _WorkoutPlanImpl({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    _is.UuidValue? authorMembershipId,
    required String title,
    required int version,
    required bool archived,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         organizationId: organizationId,
         authorMembershipId: authorMembershipId,
         title: title,
         version: version,
         archived: archived,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [WorkoutPlan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  WorkoutPlan copyWith({
    Object? id = _Undefined,
    _is.UuidValue? organizationId,
    Object? authorMembershipId = _Undefined,
    String? title,
    int? version,
    bool? archived,
    DateTime? updatedAt,
  }) {
    return WorkoutPlan(
      id: id is _is.UuidValue? ? id : this.id,
      organizationId: organizationId ?? this.organizationId,
      authorMembershipId: authorMembershipId is _is.UuidValue?
          ? authorMembershipId
          : this.authorMembershipId,
      title: title ?? this.title,
      version: version ?? this.version,
      archived: archived ?? this.archived,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class WorkoutPlanUpdateTable extends _is.UpdateTable<WorkoutPlanTable> {
  WorkoutPlanUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> organizationId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.organizationId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authorMembershipId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(table.authorMembershipId, value);

  _is.ColumnValue<String, String> title(String value) =>
      _is.ColumnValue(table.title, value);

  _is.ColumnValue<int, int> version(int value) =>
      _is.ColumnValue(table.version, value);

  _is.ColumnValue<bool, bool> archived(bool value) =>
      _is.ColumnValue(table.archived, value);

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(table.updatedAt, value);
}

class WorkoutPlanTable extends _is.Table<_is.UuidValue?> {
  WorkoutPlanTable({super.tableRelation})
    : super(tableName: 'move_workout_plan') {
    updateTable = WorkoutPlanUpdateTable(this);
    organizationId = _is.ColumnUuid('organizationId', this);
    authorMembershipId = _is.ColumnUuid('authorMembershipId', this);
    title = _is.ColumnString('title', this);
    version = _is.ColumnInt('version', this);
    archived = _is.ColumnBool('archived', this);
    updatedAt = _is.ColumnDateTime('updatedAt', this);
  }

  late final WorkoutPlanUpdateTable updateTable;

  late final _is.ColumnUuid organizationId;

  late final _is.ColumnUuid authorMembershipId;

  late final _is.ColumnString title;

  late final _is.ColumnInt version;

  late final _is.ColumnBool archived;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    organizationId,
    authorMembershipId,
    title,
    version,
    archived,
    updatedAt,
  ];
}

class WorkoutPlanInclude extends _is.IncludeObject {
  WorkoutPlanInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => WorkoutPlan.t;
}

class WorkoutPlanIncludeList extends _is.IncludeList {
  WorkoutPlanIncludeList._({
    _is.WhereExpressionBuilder<WorkoutPlanTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(WorkoutPlan.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => WorkoutPlan.t;
}

class WorkoutPlanRepository {
  const WorkoutPlanRepository._();

  /// Returns a list of [WorkoutPlan]s matching the given query parameters.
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
  Future<List<WorkoutPlan>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutPlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutPlanTable>? orderBy,
    _is.OrderByListBuilder<WorkoutPlanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<WorkoutPlan>(
      where: where?.call(WorkoutPlan.t),
      orderBy: orderBy?.call(WorkoutPlan.t),
      orderByList: orderByList?.call(WorkoutPlan.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [WorkoutPlan] matching the given query parameters.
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
  Future<WorkoutPlan?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutPlanTable>? where,
    int? offset,
    _is.OrderByBuilder<WorkoutPlanTable>? orderBy,
    _is.OrderByListBuilder<WorkoutPlanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<WorkoutPlan>(
      where: where?.call(WorkoutPlan.t),
      orderBy: orderBy?.call(WorkoutPlan.t),
      orderByList: orderByList?.call(WorkoutPlan.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [WorkoutPlan] by its [id] or null if no such row exists.
  Future<WorkoutPlan?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<WorkoutPlan>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [WorkoutPlan]s in the list and returns the inserted rows.
  ///
  /// The returned [WorkoutPlan]s will have their `id` fields set.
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
  Future<List<WorkoutPlan>> insert(
    _is.DatabaseSession session,
    List<WorkoutPlan> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<WorkoutPlan>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [WorkoutPlan] and returns the inserted row.
  ///
  /// The returned [WorkoutPlan] will have its `id` field set.
  Future<WorkoutPlan> insertRow(
    _is.DatabaseSession session,
    WorkoutPlan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<WorkoutPlan>(row, transaction: transaction);
  }

  /// Upserts all [WorkoutPlan]s in the list and returns the resulting rows.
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
  /// The returned [WorkoutPlan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutPlan>> upsert(
    _is.DatabaseSession session,
    List<WorkoutPlan> rows, {
    required _is.ColumnSelections<WorkoutPlanTable> conflictColumns,
    _is.ColumnSelections<WorkoutPlanTable>? updateColumns,
    _is.WhereExpressionBuilder<WorkoutPlanTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<WorkoutPlan>(
      rows,
      conflictColumns: conflictColumns(WorkoutPlan.t),
      updateColumns: updateColumns?.call(WorkoutPlan.t),
      updateWhere: updateWhere?.call(WorkoutPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [WorkoutPlan] and returns the resulting row.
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
  /// The returned [WorkoutPlan] will have its `id` field set.
  Future<WorkoutPlan?> upsertRow(
    _is.DatabaseSession session,
    WorkoutPlan row, {
    required _is.ColumnSelections<WorkoutPlanTable> conflictColumns,
    _is.ColumnSelections<WorkoutPlanTable>? updateColumns,
    _is.WhereExpressionBuilder<WorkoutPlanTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<WorkoutPlan>(
      row,
      conflictColumns: conflictColumns(WorkoutPlan.t),
      updateColumns: updateColumns?.call(WorkoutPlan.t),
      updateWhere: updateWhere?.call(WorkoutPlan.t),
      transaction: transaction,
    );
  }

  /// Updates all [WorkoutPlan]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutPlan>> update(
    _is.DatabaseSession session,
    List<WorkoutPlan> rows, {
    _is.ColumnSelections<WorkoutPlanTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<WorkoutPlan>(
      rows,
      columns: columns?.call(WorkoutPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [WorkoutPlan]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<WorkoutPlan> updateRow(
    _is.DatabaseSession session,
    WorkoutPlan row, {
    _is.ColumnSelections<WorkoutPlanTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<WorkoutPlan>(
      row,
      columns: columns?.call(WorkoutPlan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [WorkoutPlan] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<WorkoutPlan?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<WorkoutPlanUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<WorkoutPlan>(
      id,
      columnValues: columnValues(WorkoutPlan.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [WorkoutPlan]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutPlan>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<WorkoutPlanUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<WorkoutPlanTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutPlanTable>? orderBy,
    _is.OrderByListBuilder<WorkoutPlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<WorkoutPlan>(
      columnValues: columnValues(WorkoutPlan.t.updateTable),
      where: where(WorkoutPlan.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WorkoutPlan.t),
      orderByList: orderByList?.call(WorkoutPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [WorkoutPlan]s in the list and returns the deleted rows.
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
  Future<List<WorkoutPlan>> delete(
    _is.DatabaseSession session,
    List<WorkoutPlan> rows, {
    _is.OrderByBuilder<WorkoutPlanTable>? orderBy,
    _is.OrderByListBuilder<WorkoutPlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<WorkoutPlan>(
      rows,
      orderBy: orderBy?.call(WorkoutPlan.t),
      orderByList: orderByList?.call(WorkoutPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [WorkoutPlan].
  Future<WorkoutPlan> deleteRow(
    _is.DatabaseSession session,
    WorkoutPlan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<WorkoutPlan>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutPlan>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WorkoutPlanTable> where,
    _is.OrderByBuilder<WorkoutPlanTable>? orderBy,
    _is.OrderByListBuilder<WorkoutPlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<WorkoutPlan>(
      where: where(WorkoutPlan.t),
      orderBy: orderBy?.call(WorkoutPlan.t),
      orderByList: orderByList?.call(WorkoutPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutPlanTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<WorkoutPlan>(
      where: where?.call(WorkoutPlan.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [WorkoutPlan] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WorkoutPlanTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<WorkoutPlan>(
      where: where(WorkoutPlan.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

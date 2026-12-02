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

abstract class WorkoutSession
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  WorkoutSession._({
    this.id,
    required this.organizationId,
    required this.assignmentId,
    this.memberMembershipId,
    required this.active,
    this.startedAt,
    this.endedAt,
    this.restUntil,
    this.setUntil,
  });

  factory WorkoutSession({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required _is.UuidValue assignmentId,
    _is.UuidValue? memberMembershipId,
    required bool active,
    DateTime? startedAt,
    DateTime? endedAt,
    DateTime? restUntil,
    DateTime? setUntil,
  }) = _WorkoutSessionImpl;

  factory WorkoutSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return WorkoutSession(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      organizationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['organizationId'],
      ),
      assignmentId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['assignmentId'],
      ),
      memberMembershipId: jsonSerialization['memberMembershipId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['memberMembershipId'],
            ),
      active: _is.BoolJsonExtension.fromJson(jsonSerialization['active']),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
      restUntil: jsonSerialization['restUntil'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['restUntil']),
      setUntil: jsonSerialization['setUntil'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['setUntil']),
    );
  }

  static final t = WorkoutSessionTable();

  static const db = WorkoutSessionRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue organizationId;

  _is.UuidValue assignmentId;

  _is.UuidValue? memberMembershipId;

  bool active;

  DateTime? startedAt;

  DateTime? endedAt;

  DateTime? restUntil;

  DateTime? setUntil;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [WorkoutSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  WorkoutSession copyWith({
    _is.UuidValue? id,
    _is.UuidValue? organizationId,
    _is.UuidValue? assignmentId,
    _is.UuidValue? memberMembershipId,
    bool? active,
    DateTime? startedAt,
    DateTime? endedAt,
    DateTime? restUntil,
    DateTime? setUntil,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WorkoutSession',
      if (id != null) 'id': id?.toJson(),
      'organizationId': organizationId.toJson(),
      'assignmentId': assignmentId.toJson(),
      if (memberMembershipId != null)
        'memberMembershipId': memberMembershipId?.toJson(),
      'active': active,
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      if (restUntil != null) 'restUntil': restUntil?.toJson(),
      if (setUntil != null) 'setUntil': setUntil?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static WorkoutSessionInclude include() {
    return WorkoutSessionInclude._();
  }

  static WorkoutSessionIncludeList includeList({
    _is.WhereExpressionBuilder<WorkoutSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutSessionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutSessionTable>? orderByList,
    WorkoutSessionInclude? include,
  }) {
    return WorkoutSessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WorkoutSession.t),
      orderByList: orderByList?.call(WorkoutSession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkoutSessionImpl extends WorkoutSession {
  _WorkoutSessionImpl({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required _is.UuidValue assignmentId,
    _is.UuidValue? memberMembershipId,
    required bool active,
    DateTime? startedAt,
    DateTime? endedAt,
    DateTime? restUntil,
    DateTime? setUntil,
  }) : super._(
         id: id,
         organizationId: organizationId,
         assignmentId: assignmentId,
         memberMembershipId: memberMembershipId,
         active: active,
         startedAt: startedAt,
         endedAt: endedAt,
         restUntil: restUntil,
         setUntil: setUntil,
       );

  /// Returns a shallow copy of this [WorkoutSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  WorkoutSession copyWith({
    Object? id = _Undefined,
    _is.UuidValue? organizationId,
    _is.UuidValue? assignmentId,
    Object? memberMembershipId = _Undefined,
    bool? active,
    Object? startedAt = _Undefined,
    Object? endedAt = _Undefined,
    Object? restUntil = _Undefined,
    Object? setUntil = _Undefined,
  }) {
    return WorkoutSession(
      id: id is _is.UuidValue? ? id : this.id,
      organizationId: organizationId ?? this.organizationId,
      assignmentId: assignmentId ?? this.assignmentId,
      memberMembershipId: memberMembershipId is _is.UuidValue?
          ? memberMembershipId
          : this.memberMembershipId,
      active: active ?? this.active,
      startedAt: startedAt is DateTime? ? startedAt : this.startedAt,
      endedAt: endedAt is DateTime? ? endedAt : this.endedAt,
      restUntil: restUntil is DateTime? ? restUntil : this.restUntil,
      setUntil: setUntil is DateTime? ? setUntil : this.setUntil,
    );
  }
}

class WorkoutSessionUpdateTable extends _is.UpdateTable<WorkoutSessionTable> {
  WorkoutSessionUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> organizationId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.organizationId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> assignmentId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.assignmentId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> memberMembershipId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(table.memberMembershipId, value);

  _is.ColumnValue<bool, bool> active(bool value) =>
      _is.ColumnValue(table.active, value);

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime? value) =>
      _is.ColumnValue(table.startedAt, value);

  _is.ColumnValue<DateTime, DateTime> endedAt(DateTime? value) =>
      _is.ColumnValue(table.endedAt, value);

  _is.ColumnValue<DateTime, DateTime> restUntil(DateTime? value) =>
      _is.ColumnValue(table.restUntil, value);

  _is.ColumnValue<DateTime, DateTime> setUntil(DateTime? value) =>
      _is.ColumnValue(table.setUntil, value);
}

class WorkoutSessionTable extends _is.Table<_is.UuidValue?> {
  WorkoutSessionTable({super.tableRelation})
    : super(tableName: 'move_workout_session') {
    updateTable = WorkoutSessionUpdateTable(this);
    organizationId = _is.ColumnUuid('organizationId', this);
    assignmentId = _is.ColumnUuid('assignmentId', this);
    memberMembershipId = _is.ColumnUuid('memberMembershipId', this);
    active = _is.ColumnBool('active', this);
    startedAt = _is.ColumnDateTime('startedAt', this);
    endedAt = _is.ColumnDateTime('endedAt', this);
    restUntil = _is.ColumnDateTime('restUntil', this);
    setUntil = _is.ColumnDateTime('setUntil', this);
  }

  late final WorkoutSessionUpdateTable updateTable;

  late final _is.ColumnUuid organizationId;

  late final _is.ColumnUuid assignmentId;

  late final _is.ColumnUuid memberMembershipId;

  late final _is.ColumnBool active;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime endedAt;

  late final _is.ColumnDateTime restUntil;

  late final _is.ColumnDateTime setUntil;

  @override
  List<_is.Column> get columns => [
    id,
    organizationId,
    assignmentId,
    memberMembershipId,
    active,
    startedAt,
    endedAt,
    restUntil,
    setUntil,
  ];
}

class WorkoutSessionInclude extends _is.IncludeObject {
  WorkoutSessionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => WorkoutSession.t;
}

class WorkoutSessionIncludeList extends _is.IncludeList {
  WorkoutSessionIncludeList._({
    _is.WhereExpressionBuilder<WorkoutSessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(WorkoutSession.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => WorkoutSession.t;
}

class WorkoutSessionRepository {
  const WorkoutSessionRepository._();

  /// Returns a list of [WorkoutSession]s matching the given query parameters.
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
  Future<List<WorkoutSession>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutSessionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<WorkoutSession>(
      where: where?.call(WorkoutSession.t),
      orderBy: orderBy?.call(WorkoutSession.t),
      orderByList: orderByList?.call(WorkoutSession.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [WorkoutSession] matching the given query parameters.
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
  Future<WorkoutSession?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutSessionTable>? where,
    int? offset,
    _is.OrderByBuilder<WorkoutSessionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<WorkoutSession>(
      where: where?.call(WorkoutSession.t),
      orderBy: orderBy?.call(WorkoutSession.t),
      orderByList: orderByList?.call(WorkoutSession.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [WorkoutSession] by its [id] or null if no such row exists.
  Future<WorkoutSession?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<WorkoutSession>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [WorkoutSession]s in the list and returns the inserted rows.
  ///
  /// The returned [WorkoutSession]s will have their `id` fields set.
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
  Future<List<WorkoutSession>> insert(
    _is.DatabaseSession session,
    List<WorkoutSession> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<WorkoutSession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [WorkoutSession] and returns the inserted row.
  ///
  /// The returned [WorkoutSession] will have its `id` field set.
  Future<WorkoutSession> insertRow(
    _is.DatabaseSession session,
    WorkoutSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<WorkoutSession>(row, transaction: transaction);
  }

  /// Upserts all [WorkoutSession]s in the list and returns the resulting rows.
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
  /// The returned [WorkoutSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutSession>> upsert(
    _is.DatabaseSession session,
    List<WorkoutSession> rows, {
    required _is.ColumnSelections<WorkoutSessionTable> conflictColumns,
    _is.ColumnSelections<WorkoutSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<WorkoutSessionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<WorkoutSession>(
      rows,
      conflictColumns: conflictColumns(WorkoutSession.t),
      updateColumns: updateColumns?.call(WorkoutSession.t),
      updateWhere: updateWhere?.call(WorkoutSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [WorkoutSession] and returns the resulting row.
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
  /// The returned [WorkoutSession] will have its `id` field set.
  Future<WorkoutSession?> upsertRow(
    _is.DatabaseSession session,
    WorkoutSession row, {
    required _is.ColumnSelections<WorkoutSessionTable> conflictColumns,
    _is.ColumnSelections<WorkoutSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<WorkoutSessionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<WorkoutSession>(
      row,
      conflictColumns: conflictColumns(WorkoutSession.t),
      updateColumns: updateColumns?.call(WorkoutSession.t),
      updateWhere: updateWhere?.call(WorkoutSession.t),
      transaction: transaction,
    );
  }

  /// Updates all [WorkoutSession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutSession>> update(
    _is.DatabaseSession session,
    List<WorkoutSession> rows, {
    _is.ColumnSelections<WorkoutSessionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<WorkoutSession>(
      rows,
      columns: columns?.call(WorkoutSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [WorkoutSession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<WorkoutSession> updateRow(
    _is.DatabaseSession session,
    WorkoutSession row, {
    _is.ColumnSelections<WorkoutSessionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<WorkoutSession>(
      row,
      columns: columns?.call(WorkoutSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [WorkoutSession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<WorkoutSession?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<WorkoutSessionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<WorkoutSession>(
      id,
      columnValues: columnValues(WorkoutSession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [WorkoutSession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutSession>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<WorkoutSessionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<WorkoutSessionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutSessionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<WorkoutSession>(
      columnValues: columnValues(WorkoutSession.t.updateTable),
      where: where(WorkoutSession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WorkoutSession.t),
      orderByList: orderByList?.call(WorkoutSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [WorkoutSession]s in the list and returns the deleted rows.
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
  Future<List<WorkoutSession>> delete(
    _is.DatabaseSession session,
    List<WorkoutSession> rows, {
    _is.OrderByBuilder<WorkoutSessionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<WorkoutSession>(
      rows,
      orderBy: orderBy?.call(WorkoutSession.t),
      orderByList: orderByList?.call(WorkoutSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [WorkoutSession].
  Future<WorkoutSession> deleteRow(
    _is.DatabaseSession session,
    WorkoutSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<WorkoutSession>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutSession>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WorkoutSessionTable> where,
    _is.OrderByBuilder<WorkoutSessionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<WorkoutSession>(
      where: where(WorkoutSession.t),
      orderBy: orderBy?.call(WorkoutSession.t),
      orderByList: orderByList?.call(WorkoutSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutSessionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<WorkoutSession>(
      where: where?.call(WorkoutSession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [WorkoutSession] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WorkoutSessionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<WorkoutSession>(
      where: where(WorkoutSession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

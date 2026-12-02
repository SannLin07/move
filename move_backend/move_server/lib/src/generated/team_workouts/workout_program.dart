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

abstract class WorkoutProgram
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  WorkoutProgram._({
    this.id,
    required this.organizationId,
    this.authorMembershipId,
    required this.memberMembershipId,
    required this.planId,
    required this.planVersionId,
    required this.requestId,
    required this.startDay,
    required this.planningTimezone,
    required this.revision,
    required this.createdAt,
  });

  factory WorkoutProgram({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    _is.UuidValue? authorMembershipId,
    required _is.UuidValue memberMembershipId,
    required _is.UuidValue planId,
    required _is.UuidValue planVersionId,
    required _is.UuidValue requestId,
    required String startDay,
    required String planningTimezone,
    required int revision,
    required DateTime createdAt,
  }) = _WorkoutProgramImpl;

  factory WorkoutProgram.fromJson(Map<String, dynamic> jsonSerialization) {
    return WorkoutProgram(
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
      memberMembershipId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['memberMembershipId'],
      ),
      planId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['planId']),
      planVersionId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['planVersionId'],
      ),
      requestId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['requestId'],
      ),
      startDay: jsonSerialization['startDay'] as String,
      planningTimezone: jsonSerialization['planningTimezone'] as String,
      revision: jsonSerialization['revision'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = WorkoutProgramTable();

  static const db = WorkoutProgramRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue organizationId;

  _is.UuidValue? authorMembershipId;

  _is.UuidValue memberMembershipId;

  _is.UuidValue planId;

  _is.UuidValue planVersionId;

  _is.UuidValue requestId;

  String startDay;

  String planningTimezone;

  int revision;

  DateTime createdAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [WorkoutProgram]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  WorkoutProgram copyWith({
    _is.UuidValue? id,
    _is.UuidValue? organizationId,
    _is.UuidValue? authorMembershipId,
    _is.UuidValue? memberMembershipId,
    _is.UuidValue? planId,
    _is.UuidValue? planVersionId,
    _is.UuidValue? requestId,
    String? startDay,
    String? planningTimezone,
    int? revision,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WorkoutProgram',
      if (id != null) 'id': id?.toJson(),
      'organizationId': organizationId.toJson(),
      if (authorMembershipId != null)
        'authorMembershipId': authorMembershipId?.toJson(),
      'memberMembershipId': memberMembershipId.toJson(),
      'planId': planId.toJson(),
      'planVersionId': planVersionId.toJson(),
      'requestId': requestId.toJson(),
      'startDay': startDay,
      'planningTimezone': planningTimezone,
      'revision': revision,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static WorkoutProgramInclude include() {
    return WorkoutProgramInclude._();
  }

  static WorkoutProgramIncludeList includeList({
    _is.WhereExpressionBuilder<WorkoutProgramTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutProgramTable>? orderBy,
    _is.OrderByListBuilder<WorkoutProgramTable>? orderByList,
    WorkoutProgramInclude? include,
  }) {
    return WorkoutProgramIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WorkoutProgram.t),
      orderByList: orderByList?.call(WorkoutProgram.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkoutProgramImpl extends WorkoutProgram {
  _WorkoutProgramImpl({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    _is.UuidValue? authorMembershipId,
    required _is.UuidValue memberMembershipId,
    required _is.UuidValue planId,
    required _is.UuidValue planVersionId,
    required _is.UuidValue requestId,
    required String startDay,
    required String planningTimezone,
    required int revision,
    required DateTime createdAt,
  }) : super._(
         id: id,
         organizationId: organizationId,
         authorMembershipId: authorMembershipId,
         memberMembershipId: memberMembershipId,
         planId: planId,
         planVersionId: planVersionId,
         requestId: requestId,
         startDay: startDay,
         planningTimezone: planningTimezone,
         revision: revision,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [WorkoutProgram]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  WorkoutProgram copyWith({
    Object? id = _Undefined,
    _is.UuidValue? organizationId,
    Object? authorMembershipId = _Undefined,
    _is.UuidValue? memberMembershipId,
    _is.UuidValue? planId,
    _is.UuidValue? planVersionId,
    _is.UuidValue? requestId,
    String? startDay,
    String? planningTimezone,
    int? revision,
    DateTime? createdAt,
  }) {
    return WorkoutProgram(
      id: id is _is.UuidValue? ? id : this.id,
      organizationId: organizationId ?? this.organizationId,
      authorMembershipId: authorMembershipId is _is.UuidValue?
          ? authorMembershipId
          : this.authorMembershipId,
      memberMembershipId: memberMembershipId ?? this.memberMembershipId,
      planId: planId ?? this.planId,
      planVersionId: planVersionId ?? this.planVersionId,
      requestId: requestId ?? this.requestId,
      startDay: startDay ?? this.startDay,
      planningTimezone: planningTimezone ?? this.planningTimezone,
      revision: revision ?? this.revision,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class WorkoutProgramUpdateTable extends _is.UpdateTable<WorkoutProgramTable> {
  WorkoutProgramUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> organizationId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.organizationId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authorMembershipId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(table.authorMembershipId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> memberMembershipId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.memberMembershipId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> planId(_is.UuidValue value) =>
      _is.ColumnValue(table.planId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> planVersionId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.planVersionId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> requestId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.requestId, value);

  _is.ColumnValue<String, String> startDay(String value) =>
      _is.ColumnValue(table.startDay, value);

  _is.ColumnValue<String, String> planningTimezone(String value) =>
      _is.ColumnValue(table.planningTimezone, value);

  _is.ColumnValue<int, int> revision(int value) =>
      _is.ColumnValue(table.revision, value);

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(table.createdAt, value);
}

class WorkoutProgramTable extends _is.Table<_is.UuidValue?> {
  WorkoutProgramTable({super.tableRelation})
    : super(tableName: 'move_workout_program') {
    updateTable = WorkoutProgramUpdateTable(this);
    organizationId = _is.ColumnUuid('organizationId', this);
    authorMembershipId = _is.ColumnUuid('authorMembershipId', this);
    memberMembershipId = _is.ColumnUuid('memberMembershipId', this);
    planId = _is.ColumnUuid('planId', this);
    planVersionId = _is.ColumnUuid('planVersionId', this);
    requestId = _is.ColumnUuid('requestId', this);
    startDay = _is.ColumnString('startDay', this);
    planningTimezone = _is.ColumnString('planningTimezone', this);
    revision = _is.ColumnInt('revision', this);
    createdAt = _is.ColumnDateTime('createdAt', this);
  }

  late final WorkoutProgramUpdateTable updateTable;

  late final _is.ColumnUuid organizationId;

  late final _is.ColumnUuid authorMembershipId;

  late final _is.ColumnUuid memberMembershipId;

  late final _is.ColumnUuid planId;

  late final _is.ColumnUuid planVersionId;

  late final _is.ColumnUuid requestId;

  late final _is.ColumnString startDay;

  late final _is.ColumnString planningTimezone;

  late final _is.ColumnInt revision;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    organizationId,
    authorMembershipId,
    memberMembershipId,
    planId,
    planVersionId,
    requestId,
    startDay,
    planningTimezone,
    revision,
    createdAt,
  ];
}

class WorkoutProgramInclude extends _is.IncludeObject {
  WorkoutProgramInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => WorkoutProgram.t;
}

class WorkoutProgramIncludeList extends _is.IncludeList {
  WorkoutProgramIncludeList._({
    _is.WhereExpressionBuilder<WorkoutProgramTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(WorkoutProgram.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => WorkoutProgram.t;
}

class WorkoutProgramRepository {
  const WorkoutProgramRepository._();

  /// Returns a list of [WorkoutProgram]s matching the given query parameters.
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
  Future<List<WorkoutProgram>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutProgramTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutProgramTable>? orderBy,
    _is.OrderByListBuilder<WorkoutProgramTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<WorkoutProgram>(
      where: where?.call(WorkoutProgram.t),
      orderBy: orderBy?.call(WorkoutProgram.t),
      orderByList: orderByList?.call(WorkoutProgram.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [WorkoutProgram] matching the given query parameters.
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
  Future<WorkoutProgram?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutProgramTable>? where,
    int? offset,
    _is.OrderByBuilder<WorkoutProgramTable>? orderBy,
    _is.OrderByListBuilder<WorkoutProgramTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<WorkoutProgram>(
      where: where?.call(WorkoutProgram.t),
      orderBy: orderBy?.call(WorkoutProgram.t),
      orderByList: orderByList?.call(WorkoutProgram.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [WorkoutProgram] by its [id] or null if no such row exists.
  Future<WorkoutProgram?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<WorkoutProgram>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [WorkoutProgram]s in the list and returns the inserted rows.
  ///
  /// The returned [WorkoutProgram]s will have their `id` fields set.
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
  Future<List<WorkoutProgram>> insert(
    _is.DatabaseSession session,
    List<WorkoutProgram> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<WorkoutProgram>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [WorkoutProgram] and returns the inserted row.
  ///
  /// The returned [WorkoutProgram] will have its `id` field set.
  Future<WorkoutProgram> insertRow(
    _is.DatabaseSession session,
    WorkoutProgram row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<WorkoutProgram>(row, transaction: transaction);
  }

  /// Upserts all [WorkoutProgram]s in the list and returns the resulting rows.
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
  /// The returned [WorkoutProgram]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutProgram>> upsert(
    _is.DatabaseSession session,
    List<WorkoutProgram> rows, {
    required _is.ColumnSelections<WorkoutProgramTable> conflictColumns,
    _is.ColumnSelections<WorkoutProgramTable>? updateColumns,
    _is.WhereExpressionBuilder<WorkoutProgramTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<WorkoutProgram>(
      rows,
      conflictColumns: conflictColumns(WorkoutProgram.t),
      updateColumns: updateColumns?.call(WorkoutProgram.t),
      updateWhere: updateWhere?.call(WorkoutProgram.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [WorkoutProgram] and returns the resulting row.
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
  /// The returned [WorkoutProgram] will have its `id` field set.
  Future<WorkoutProgram?> upsertRow(
    _is.DatabaseSession session,
    WorkoutProgram row, {
    required _is.ColumnSelections<WorkoutProgramTable> conflictColumns,
    _is.ColumnSelections<WorkoutProgramTable>? updateColumns,
    _is.WhereExpressionBuilder<WorkoutProgramTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<WorkoutProgram>(
      row,
      conflictColumns: conflictColumns(WorkoutProgram.t),
      updateColumns: updateColumns?.call(WorkoutProgram.t),
      updateWhere: updateWhere?.call(WorkoutProgram.t),
      transaction: transaction,
    );
  }

  /// Updates all [WorkoutProgram]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutProgram>> update(
    _is.DatabaseSession session,
    List<WorkoutProgram> rows, {
    _is.ColumnSelections<WorkoutProgramTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<WorkoutProgram>(
      rows,
      columns: columns?.call(WorkoutProgram.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [WorkoutProgram]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<WorkoutProgram> updateRow(
    _is.DatabaseSession session,
    WorkoutProgram row, {
    _is.ColumnSelections<WorkoutProgramTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<WorkoutProgram>(
      row,
      columns: columns?.call(WorkoutProgram.t),
      transaction: transaction,
    );
  }

  /// Updates a single [WorkoutProgram] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<WorkoutProgram?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<WorkoutProgramUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<WorkoutProgram>(
      id,
      columnValues: columnValues(WorkoutProgram.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [WorkoutProgram]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutProgram>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<WorkoutProgramUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<WorkoutProgramTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutProgramTable>? orderBy,
    _is.OrderByListBuilder<WorkoutProgramTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<WorkoutProgram>(
      columnValues: columnValues(WorkoutProgram.t.updateTable),
      where: where(WorkoutProgram.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WorkoutProgram.t),
      orderByList: orderByList?.call(WorkoutProgram.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [WorkoutProgram]s in the list and returns the deleted rows.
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
  Future<List<WorkoutProgram>> delete(
    _is.DatabaseSession session,
    List<WorkoutProgram> rows, {
    _is.OrderByBuilder<WorkoutProgramTable>? orderBy,
    _is.OrderByListBuilder<WorkoutProgramTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<WorkoutProgram>(
      rows,
      orderBy: orderBy?.call(WorkoutProgram.t),
      orderByList: orderByList?.call(WorkoutProgram.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [WorkoutProgram].
  Future<WorkoutProgram> deleteRow(
    _is.DatabaseSession session,
    WorkoutProgram row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<WorkoutProgram>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutProgram>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WorkoutProgramTable> where,
    _is.OrderByBuilder<WorkoutProgramTable>? orderBy,
    _is.OrderByListBuilder<WorkoutProgramTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<WorkoutProgram>(
      where: where(WorkoutProgram.t),
      orderBy: orderBy?.call(WorkoutProgram.t),
      orderByList: orderByList?.call(WorkoutProgram.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutProgramTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<WorkoutProgram>(
      where: where?.call(WorkoutProgram.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [WorkoutProgram] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WorkoutProgramTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<WorkoutProgram>(
      where: where(WorkoutProgram.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

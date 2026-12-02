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

abstract class TrainerMemberAssignment
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  TrainerMemberAssignment._({
    this.id,
    required this.organizationId,
    required this.trainerMembershipId,
    required this.memberMembershipId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TrainerMemberAssignment({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required _is.UuidValue trainerMembershipId,
    required _is.UuidValue memberMembershipId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _TrainerMemberAssignmentImpl;

  factory TrainerMemberAssignment.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TrainerMemberAssignment(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      organizationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['organizationId'],
      ),
      trainerMembershipId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['trainerMembershipId'],
      ),
      memberMembershipId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['memberMembershipId'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = TrainerMemberAssignmentTable();

  static const db = TrainerMemberAssignmentRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue organizationId;

  _is.UuidValue trainerMembershipId;

  _is.UuidValue memberMembershipId;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [TrainerMemberAssignment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TrainerMemberAssignment copyWith({
    _is.UuidValue? id,
    _is.UuidValue? organizationId,
    _is.UuidValue? trainerMembershipId,
    _is.UuidValue? memberMembershipId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TrainerMemberAssignment',
      if (id != null) 'id': id?.toJson(),
      'organizationId': organizationId.toJson(),
      'trainerMembershipId': trainerMembershipId.toJson(),
      'memberMembershipId': memberMembershipId.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static TrainerMemberAssignmentInclude include() {
    return TrainerMemberAssignmentInclude._();
  }

  static TrainerMemberAssignmentIncludeList includeList({
    _is.WhereExpressionBuilder<TrainerMemberAssignmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TrainerMemberAssignmentTable>? orderBy,
    _is.OrderByListBuilder<TrainerMemberAssignmentTable>? orderByList,
    TrainerMemberAssignmentInclude? include,
  }) {
    return TrainerMemberAssignmentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TrainerMemberAssignment.t),
      orderByList: orderByList?.call(TrainerMemberAssignment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TrainerMemberAssignmentImpl extends TrainerMemberAssignment {
  _TrainerMemberAssignmentImpl({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required _is.UuidValue trainerMembershipId,
    required _is.UuidValue memberMembershipId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         organizationId: organizationId,
         trainerMembershipId: trainerMembershipId,
         memberMembershipId: memberMembershipId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [TrainerMemberAssignment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TrainerMemberAssignment copyWith({
    Object? id = _Undefined,
    _is.UuidValue? organizationId,
    _is.UuidValue? trainerMembershipId,
    _is.UuidValue? memberMembershipId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TrainerMemberAssignment(
      id: id is _is.UuidValue? ? id : this.id,
      organizationId: organizationId ?? this.organizationId,
      trainerMembershipId: trainerMembershipId ?? this.trainerMembershipId,
      memberMembershipId: memberMembershipId ?? this.memberMembershipId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class TrainerMemberAssignmentUpdateTable
    extends _is.UpdateTable<TrainerMemberAssignmentTable> {
  TrainerMemberAssignmentUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> organizationId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.organizationId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> trainerMembershipId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.trainerMembershipId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> memberMembershipId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.memberMembershipId, value);

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(table.createdAt, value);

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(table.updatedAt, value);
}

class TrainerMemberAssignmentTable extends _is.Table<_is.UuidValue?> {
  TrainerMemberAssignmentTable({super.tableRelation})
    : super(tableName: 'move_trainer_member_assignment') {
    updateTable = TrainerMemberAssignmentUpdateTable(this);
    organizationId = _is.ColumnUuid('organizationId', this);
    trainerMembershipId = _is.ColumnUuid('trainerMembershipId', this);
    memberMembershipId = _is.ColumnUuid('memberMembershipId', this);
    createdAt = _is.ColumnDateTime('createdAt', this);
    updatedAt = _is.ColumnDateTime('updatedAt', this);
  }

  late final TrainerMemberAssignmentUpdateTable updateTable;

  late final _is.ColumnUuid organizationId;

  late final _is.ColumnUuid trainerMembershipId;

  late final _is.ColumnUuid memberMembershipId;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    organizationId,
    trainerMembershipId,
    memberMembershipId,
    createdAt,
    updatedAt,
  ];
}

class TrainerMemberAssignmentInclude extends _is.IncludeObject {
  TrainerMemberAssignmentInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => TrainerMemberAssignment.t;
}

class TrainerMemberAssignmentIncludeList extends _is.IncludeList {
  TrainerMemberAssignmentIncludeList._({
    _is.WhereExpressionBuilder<TrainerMemberAssignmentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TrainerMemberAssignment.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => TrainerMemberAssignment.t;
}

class TrainerMemberAssignmentRepository {
  const TrainerMemberAssignmentRepository._();

  /// Returns a list of [TrainerMemberAssignment]s matching the given query parameters.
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
  Future<List<TrainerMemberAssignment>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TrainerMemberAssignmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TrainerMemberAssignmentTable>? orderBy,
    _is.OrderByListBuilder<TrainerMemberAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TrainerMemberAssignment>(
      where: where?.call(TrainerMemberAssignment.t),
      orderBy: orderBy?.call(TrainerMemberAssignment.t),
      orderByList: orderByList?.call(TrainerMemberAssignment.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [TrainerMemberAssignment] matching the given query parameters.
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
  Future<TrainerMemberAssignment?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TrainerMemberAssignmentTable>? where,
    int? offset,
    _is.OrderByBuilder<TrainerMemberAssignmentTable>? orderBy,
    _is.OrderByListBuilder<TrainerMemberAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TrainerMemberAssignment>(
      where: where?.call(TrainerMemberAssignment.t),
      orderBy: orderBy?.call(TrainerMemberAssignment.t),
      orderByList: orderByList?.call(TrainerMemberAssignment.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TrainerMemberAssignment] by its [id] or null if no such row exists.
  Future<TrainerMemberAssignment?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TrainerMemberAssignment>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TrainerMemberAssignment]s in the list and returns the inserted rows.
  ///
  /// The returned [TrainerMemberAssignment]s will have their `id` fields set.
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
  Future<List<TrainerMemberAssignment>> insert(
    _is.DatabaseSession session,
    List<TrainerMemberAssignment> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TrainerMemberAssignment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TrainerMemberAssignment] and returns the inserted row.
  ///
  /// The returned [TrainerMemberAssignment] will have its `id` field set.
  Future<TrainerMemberAssignment> insertRow(
    _is.DatabaseSession session,
    TrainerMemberAssignment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TrainerMemberAssignment>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TrainerMemberAssignment]s in the list and returns the resulting rows.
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
  /// The returned [TrainerMemberAssignment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TrainerMemberAssignment>> upsert(
    _is.DatabaseSession session,
    List<TrainerMemberAssignment> rows, {
    required _is.ColumnSelections<TrainerMemberAssignmentTable> conflictColumns,
    _is.ColumnSelections<TrainerMemberAssignmentTable>? updateColumns,
    _is.WhereExpressionBuilder<TrainerMemberAssignmentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TrainerMemberAssignment>(
      rows,
      conflictColumns: conflictColumns(TrainerMemberAssignment.t),
      updateColumns: updateColumns?.call(TrainerMemberAssignment.t),
      updateWhere: updateWhere?.call(TrainerMemberAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TrainerMemberAssignment] and returns the resulting row.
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
  /// The returned [TrainerMemberAssignment] will have its `id` field set.
  Future<TrainerMemberAssignment?> upsertRow(
    _is.DatabaseSession session,
    TrainerMemberAssignment row, {
    required _is.ColumnSelections<TrainerMemberAssignmentTable> conflictColumns,
    _is.ColumnSelections<TrainerMemberAssignmentTable>? updateColumns,
    _is.WhereExpressionBuilder<TrainerMemberAssignmentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TrainerMemberAssignment>(
      row,
      conflictColumns: conflictColumns(TrainerMemberAssignment.t),
      updateColumns: updateColumns?.call(TrainerMemberAssignment.t),
      updateWhere: updateWhere?.call(TrainerMemberAssignment.t),
      transaction: transaction,
    );
  }

  /// Updates all [TrainerMemberAssignment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TrainerMemberAssignment>> update(
    _is.DatabaseSession session,
    List<TrainerMemberAssignment> rows, {
    _is.ColumnSelections<TrainerMemberAssignmentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TrainerMemberAssignment>(
      rows,
      columns: columns?.call(TrainerMemberAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TrainerMemberAssignment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TrainerMemberAssignment> updateRow(
    _is.DatabaseSession session,
    TrainerMemberAssignment row, {
    _is.ColumnSelections<TrainerMemberAssignmentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TrainerMemberAssignment>(
      row,
      columns: columns?.call(TrainerMemberAssignment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TrainerMemberAssignment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TrainerMemberAssignment?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<TrainerMemberAssignmentUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TrainerMemberAssignment>(
      id,
      columnValues: columnValues(TrainerMemberAssignment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TrainerMemberAssignment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TrainerMemberAssignment>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TrainerMemberAssignmentUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<TrainerMemberAssignmentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TrainerMemberAssignmentTable>? orderBy,
    _is.OrderByListBuilder<TrainerMemberAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TrainerMemberAssignment>(
      columnValues: columnValues(TrainerMemberAssignment.t.updateTable),
      where: where(TrainerMemberAssignment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TrainerMemberAssignment.t),
      orderByList: orderByList?.call(TrainerMemberAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TrainerMemberAssignment]s in the list and returns the deleted rows.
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
  Future<List<TrainerMemberAssignment>> delete(
    _is.DatabaseSession session,
    List<TrainerMemberAssignment> rows, {
    _is.OrderByBuilder<TrainerMemberAssignmentTable>? orderBy,
    _is.OrderByListBuilder<TrainerMemberAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TrainerMemberAssignment>(
      rows,
      orderBy: orderBy?.call(TrainerMemberAssignment.t),
      orderByList: orderByList?.call(TrainerMemberAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TrainerMemberAssignment].
  Future<TrainerMemberAssignment> deleteRow(
    _is.DatabaseSession session,
    TrainerMemberAssignment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TrainerMemberAssignment>(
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
  Future<List<TrainerMemberAssignment>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TrainerMemberAssignmentTable> where,
    _is.OrderByBuilder<TrainerMemberAssignmentTable>? orderBy,
    _is.OrderByListBuilder<TrainerMemberAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TrainerMemberAssignment>(
      where: where(TrainerMemberAssignment.t),
      orderBy: orderBy?.call(TrainerMemberAssignment.t),
      orderByList: orderByList?.call(TrainerMemberAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TrainerMemberAssignmentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TrainerMemberAssignment>(
      where: where?.call(TrainerMemberAssignment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TrainerMemberAssignment] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TrainerMemberAssignmentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TrainerMemberAssignment>(
      where: where(TrainerMemberAssignment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

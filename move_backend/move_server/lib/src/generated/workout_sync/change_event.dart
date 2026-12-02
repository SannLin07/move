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

abstract class ChangeEvent
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  ChangeEvent._({
    this.id,
    required this.organizationId,
    required this.assignmentId,
    required this.workoutId,
    required this.sequence,
    required this.revision,
    this.payload,
    required this.recordedAt,
  });

  factory ChangeEvent({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required _is.UuidValue assignmentId,
    required _is.UuidValue workoutId,
    required int sequence,
    required int revision,
    String? payload,
    required DateTime recordedAt,
  }) = _ChangeEventImpl;

  factory ChangeEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChangeEvent(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      organizationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['organizationId'],
      ),
      assignmentId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['assignmentId'],
      ),
      workoutId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['workoutId'],
      ),
      sequence: jsonSerialization['sequence'] as int,
      revision: jsonSerialization['revision'] as int,
      payload: jsonSerialization['payload'] as String?,
      recordedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
    );
  }

  static final t = ChangeEventTable();

  static const db = ChangeEventRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue organizationId;

  _is.UuidValue assignmentId;

  _is.UuidValue workoutId;

  int sequence;

  int revision;

  String? payload;

  DateTime recordedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [ChangeEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ChangeEvent copyWith({
    _is.UuidValue? id,
    _is.UuidValue? organizationId,
    _is.UuidValue? assignmentId,
    _is.UuidValue? workoutId,
    int? sequence,
    int? revision,
    String? payload,
    DateTime? recordedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChangeEvent',
      if (id != null) 'id': id?.toJson(),
      'organizationId': organizationId.toJson(),
      'assignmentId': assignmentId.toJson(),
      'workoutId': workoutId.toJson(),
      'sequence': sequence,
      'revision': revision,
      if (payload != null) 'payload': payload,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static ChangeEventInclude include() {
    return ChangeEventInclude._();
  }

  static ChangeEventIncludeList includeList({
    _is.WhereExpressionBuilder<ChangeEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChangeEventTable>? orderBy,
    _is.OrderByListBuilder<ChangeEventTable>? orderByList,
    ChangeEventInclude? include,
  }) {
    return ChangeEventIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ChangeEvent.t),
      orderByList: orderByList?.call(ChangeEvent.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChangeEventImpl extends ChangeEvent {
  _ChangeEventImpl({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required _is.UuidValue assignmentId,
    required _is.UuidValue workoutId,
    required int sequence,
    required int revision,
    String? payload,
    required DateTime recordedAt,
  }) : super._(
         id: id,
         organizationId: organizationId,
         assignmentId: assignmentId,
         workoutId: workoutId,
         sequence: sequence,
         revision: revision,
         payload: payload,
         recordedAt: recordedAt,
       );

  /// Returns a shallow copy of this [ChangeEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ChangeEvent copyWith({
    Object? id = _Undefined,
    _is.UuidValue? organizationId,
    _is.UuidValue? assignmentId,
    _is.UuidValue? workoutId,
    int? sequence,
    int? revision,
    Object? payload = _Undefined,
    DateTime? recordedAt,
  }) {
    return ChangeEvent(
      id: id is _is.UuidValue? ? id : this.id,
      organizationId: organizationId ?? this.organizationId,
      assignmentId: assignmentId ?? this.assignmentId,
      workoutId: workoutId ?? this.workoutId,
      sequence: sequence ?? this.sequence,
      revision: revision ?? this.revision,
      payload: payload is String? ? payload : this.payload,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }
}

class ChangeEventUpdateTable extends _is.UpdateTable<ChangeEventTable> {
  ChangeEventUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> organizationId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.organizationId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> assignmentId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.assignmentId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> workoutId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.workoutId, value);

  _is.ColumnValue<int, int> sequence(int value) =>
      _is.ColumnValue(table.sequence, value);

  _is.ColumnValue<int, int> revision(int value) =>
      _is.ColumnValue(table.revision, value);

  _is.ColumnValue<String, String> payload(String? value) =>
      _is.ColumnValue(table.payload, value);

  _is.ColumnValue<DateTime, DateTime> recordedAt(DateTime value) =>
      _is.ColumnValue(table.recordedAt, value);
}

class ChangeEventTable extends _is.Table<_is.UuidValue?> {
  ChangeEventTable({super.tableRelation})
    : super(tableName: 'move_workout_change_event') {
    updateTable = ChangeEventUpdateTable(this);
    organizationId = _is.ColumnUuid('organizationId', this);
    assignmentId = _is.ColumnUuid('assignmentId', this);
    workoutId = _is.ColumnUuid('workoutId', this);
    sequence = _is.ColumnInt('sequence', this);
    revision = _is.ColumnInt('revision', this);
    payload = _is.ColumnString('payload', this);
    recordedAt = _is.ColumnDateTime('recordedAt', this);
  }

  late final ChangeEventUpdateTable updateTable;

  late final _is.ColumnUuid organizationId;

  late final _is.ColumnUuid assignmentId;

  late final _is.ColumnUuid workoutId;

  late final _is.ColumnInt sequence;

  late final _is.ColumnInt revision;

  late final _is.ColumnString payload;

  late final _is.ColumnDateTime recordedAt;

  @override
  List<_is.Column> get columns => [
    id,
    organizationId,
    assignmentId,
    workoutId,
    sequence,
    revision,
    payload,
    recordedAt,
  ];
}

class ChangeEventInclude extends _is.IncludeObject {
  ChangeEventInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => ChangeEvent.t;
}

class ChangeEventIncludeList extends _is.IncludeList {
  ChangeEventIncludeList._({
    _is.WhereExpressionBuilder<ChangeEventTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ChangeEvent.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => ChangeEvent.t;
}

class ChangeEventRepository {
  const ChangeEventRepository._();

  /// Returns a list of [ChangeEvent]s matching the given query parameters.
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
  Future<List<ChangeEvent>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChangeEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChangeEventTable>? orderBy,
    _is.OrderByListBuilder<ChangeEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ChangeEvent>(
      where: where?.call(ChangeEvent.t),
      orderBy: orderBy?.call(ChangeEvent.t),
      orderByList: orderByList?.call(ChangeEvent.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ChangeEvent] matching the given query parameters.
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
  Future<ChangeEvent?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChangeEventTable>? where,
    int? offset,
    _is.OrderByBuilder<ChangeEventTable>? orderBy,
    _is.OrderByListBuilder<ChangeEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ChangeEvent>(
      where: where?.call(ChangeEvent.t),
      orderBy: orderBy?.call(ChangeEvent.t),
      orderByList: orderByList?.call(ChangeEvent.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ChangeEvent] by its [id] or null if no such row exists.
  Future<ChangeEvent?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ChangeEvent>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ChangeEvent]s in the list and returns the inserted rows.
  ///
  /// The returned [ChangeEvent]s will have their `id` fields set.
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
  Future<List<ChangeEvent>> insert(
    _is.DatabaseSession session,
    List<ChangeEvent> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ChangeEvent>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ChangeEvent] and returns the inserted row.
  ///
  /// The returned [ChangeEvent] will have its `id` field set.
  Future<ChangeEvent> insertRow(
    _is.DatabaseSession session,
    ChangeEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ChangeEvent>(row, transaction: transaction);
  }

  /// Upserts all [ChangeEvent]s in the list and returns the resulting rows.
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
  /// The returned [ChangeEvent]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChangeEvent>> upsert(
    _is.DatabaseSession session,
    List<ChangeEvent> rows, {
    required _is.ColumnSelections<ChangeEventTable> conflictColumns,
    _is.ColumnSelections<ChangeEventTable>? updateColumns,
    _is.WhereExpressionBuilder<ChangeEventTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ChangeEvent>(
      rows,
      conflictColumns: conflictColumns(ChangeEvent.t),
      updateColumns: updateColumns?.call(ChangeEvent.t),
      updateWhere: updateWhere?.call(ChangeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ChangeEvent] and returns the resulting row.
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
  /// The returned [ChangeEvent] will have its `id` field set.
  Future<ChangeEvent?> upsertRow(
    _is.DatabaseSession session,
    ChangeEvent row, {
    required _is.ColumnSelections<ChangeEventTable> conflictColumns,
    _is.ColumnSelections<ChangeEventTable>? updateColumns,
    _is.WhereExpressionBuilder<ChangeEventTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ChangeEvent>(
      row,
      conflictColumns: conflictColumns(ChangeEvent.t),
      updateColumns: updateColumns?.call(ChangeEvent.t),
      updateWhere: updateWhere?.call(ChangeEvent.t),
      transaction: transaction,
    );
  }

  /// Updates all [ChangeEvent]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChangeEvent>> update(
    _is.DatabaseSession session,
    List<ChangeEvent> rows, {
    _is.ColumnSelections<ChangeEventTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ChangeEvent>(
      rows,
      columns: columns?.call(ChangeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ChangeEvent]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ChangeEvent> updateRow(
    _is.DatabaseSession session,
    ChangeEvent row, {
    _is.ColumnSelections<ChangeEventTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ChangeEvent>(
      row,
      columns: columns?.call(ChangeEvent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ChangeEvent] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ChangeEvent?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<ChangeEventUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ChangeEvent>(
      id,
      columnValues: columnValues(ChangeEvent.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ChangeEvent]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChangeEvent>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ChangeEventUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ChangeEventTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChangeEventTable>? orderBy,
    _is.OrderByListBuilder<ChangeEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ChangeEvent>(
      columnValues: columnValues(ChangeEvent.t.updateTable),
      where: where(ChangeEvent.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ChangeEvent.t),
      orderByList: orderByList?.call(ChangeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ChangeEvent]s in the list and returns the deleted rows.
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
  Future<List<ChangeEvent>> delete(
    _is.DatabaseSession session,
    List<ChangeEvent> rows, {
    _is.OrderByBuilder<ChangeEventTable>? orderBy,
    _is.OrderByListBuilder<ChangeEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ChangeEvent>(
      rows,
      orderBy: orderBy?.call(ChangeEvent.t),
      orderByList: orderByList?.call(ChangeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ChangeEvent].
  Future<ChangeEvent> deleteRow(
    _is.DatabaseSession session,
    ChangeEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ChangeEvent>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChangeEvent>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ChangeEventTable> where,
    _is.OrderByBuilder<ChangeEventTable>? orderBy,
    _is.OrderByListBuilder<ChangeEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ChangeEvent>(
      where: where(ChangeEvent.t),
      orderBy: orderBy?.call(ChangeEvent.t),
      orderByList: orderByList?.call(ChangeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChangeEventTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ChangeEvent>(
      where: where?.call(ChangeEvent.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ChangeEvent] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ChangeEventTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ChangeEvent>(
      where: where(ChangeEvent.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

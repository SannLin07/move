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

abstract class WorkoutPlanVersion
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  WorkoutPlanVersion._({
    this.id,
    required this.organizationId,
    this.authorMembershipId,
    required this.sourceId,
    required this.number,
    required this.title,
    required this.notes,
    required this.publishedAt,
  });

  factory WorkoutPlanVersion({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    _is.UuidValue? authorMembershipId,
    required _is.UuidValue sourceId,
    required int number,
    required String title,
    required String notes,
    required DateTime publishedAt,
  }) = _WorkoutPlanVersionImpl;

  factory WorkoutPlanVersion.fromJson(Map<String, dynamic> jsonSerialization) {
    return WorkoutPlanVersion(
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
      sourceId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['sourceId'],
      ),
      number: jsonSerialization['number'] as int,
      title: jsonSerialization['title'] as String,
      notes: jsonSerialization['notes'] as String,
      publishedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['publishedAt'],
      ),
    );
  }

  static final t = WorkoutPlanVersionTable();

  static const db = WorkoutPlanVersionRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue organizationId;

  _is.UuidValue? authorMembershipId;

  _is.UuidValue sourceId;

  int number;

  String title;

  String notes;

  DateTime publishedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [WorkoutPlanVersion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  WorkoutPlanVersion copyWith({
    _is.UuidValue? id,
    _is.UuidValue? organizationId,
    _is.UuidValue? authorMembershipId,
    _is.UuidValue? sourceId,
    int? number,
    String? title,
    String? notes,
    DateTime? publishedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WorkoutPlanVersion',
      if (id != null) 'id': id?.toJson(),
      'organizationId': organizationId.toJson(),
      if (authorMembershipId != null)
        'authorMembershipId': authorMembershipId?.toJson(),
      'sourceId': sourceId.toJson(),
      'number': number,
      'title': title,
      'notes': notes,
      'publishedAt': publishedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static WorkoutPlanVersionInclude include() {
    return WorkoutPlanVersionInclude._();
  }

  static WorkoutPlanVersionIncludeList includeList({
    _is.WhereExpressionBuilder<WorkoutPlanVersionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutPlanVersionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutPlanVersionTable>? orderByList,
    WorkoutPlanVersionInclude? include,
  }) {
    return WorkoutPlanVersionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WorkoutPlanVersion.t),
      orderByList: orderByList?.call(WorkoutPlanVersion.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkoutPlanVersionImpl extends WorkoutPlanVersion {
  _WorkoutPlanVersionImpl({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    _is.UuidValue? authorMembershipId,
    required _is.UuidValue sourceId,
    required int number,
    required String title,
    required String notes,
    required DateTime publishedAt,
  }) : super._(
         id: id,
         organizationId: organizationId,
         authorMembershipId: authorMembershipId,
         sourceId: sourceId,
         number: number,
         title: title,
         notes: notes,
         publishedAt: publishedAt,
       );

  /// Returns a shallow copy of this [WorkoutPlanVersion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  WorkoutPlanVersion copyWith({
    Object? id = _Undefined,
    _is.UuidValue? organizationId,
    Object? authorMembershipId = _Undefined,
    _is.UuidValue? sourceId,
    int? number,
    String? title,
    String? notes,
    DateTime? publishedAt,
  }) {
    return WorkoutPlanVersion(
      id: id is _is.UuidValue? ? id : this.id,
      organizationId: organizationId ?? this.organizationId,
      authorMembershipId: authorMembershipId is _is.UuidValue?
          ? authorMembershipId
          : this.authorMembershipId,
      sourceId: sourceId ?? this.sourceId,
      number: number ?? this.number,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      publishedAt: publishedAt ?? this.publishedAt,
    );
  }
}

class WorkoutPlanVersionUpdateTable
    extends _is.UpdateTable<WorkoutPlanVersionTable> {
  WorkoutPlanVersionUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> organizationId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.organizationId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authorMembershipId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(table.authorMembershipId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> sourceId(_is.UuidValue value) =>
      _is.ColumnValue(table.sourceId, value);

  _is.ColumnValue<int, int> number(int value) =>
      _is.ColumnValue(table.number, value);

  _is.ColumnValue<String, String> title(String value) =>
      _is.ColumnValue(table.title, value);

  _is.ColumnValue<String, String> notes(String value) =>
      _is.ColumnValue(table.notes, value);

  _is.ColumnValue<DateTime, DateTime> publishedAt(DateTime value) =>
      _is.ColumnValue(table.publishedAt, value);
}

class WorkoutPlanVersionTable extends _is.Table<_is.UuidValue?> {
  WorkoutPlanVersionTable({super.tableRelation})
    : super(tableName: 'move_workout_plan_version') {
    updateTable = WorkoutPlanVersionUpdateTable(this);
    organizationId = _is.ColumnUuid('organizationId', this);
    authorMembershipId = _is.ColumnUuid('authorMembershipId', this);
    sourceId = _is.ColumnUuid('sourceId', this);
    number = _is.ColumnInt('number', this);
    title = _is.ColumnString('title', this);
    notes = _is.ColumnString('notes', this);
    publishedAt = _is.ColumnDateTime('publishedAt', this);
  }

  late final WorkoutPlanVersionUpdateTable updateTable;

  late final _is.ColumnUuid organizationId;

  late final _is.ColumnUuid authorMembershipId;

  late final _is.ColumnUuid sourceId;

  late final _is.ColumnInt number;

  late final _is.ColumnString title;

  late final _is.ColumnString notes;

  late final _is.ColumnDateTime publishedAt;

  @override
  List<_is.Column> get columns => [
    id,
    organizationId,
    authorMembershipId,
    sourceId,
    number,
    title,
    notes,
    publishedAt,
  ];
}

class WorkoutPlanVersionInclude extends _is.IncludeObject {
  WorkoutPlanVersionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => WorkoutPlanVersion.t;
}

class WorkoutPlanVersionIncludeList extends _is.IncludeList {
  WorkoutPlanVersionIncludeList._({
    _is.WhereExpressionBuilder<WorkoutPlanVersionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(WorkoutPlanVersion.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => WorkoutPlanVersion.t;
}

class WorkoutPlanVersionRepository {
  const WorkoutPlanVersionRepository._();

  /// Returns a list of [WorkoutPlanVersion]s matching the given query parameters.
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
  Future<List<WorkoutPlanVersion>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutPlanVersionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutPlanVersionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutPlanVersionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<WorkoutPlanVersion>(
      where: where?.call(WorkoutPlanVersion.t),
      orderBy: orderBy?.call(WorkoutPlanVersion.t),
      orderByList: orderByList?.call(WorkoutPlanVersion.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [WorkoutPlanVersion] matching the given query parameters.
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
  Future<WorkoutPlanVersion?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutPlanVersionTable>? where,
    int? offset,
    _is.OrderByBuilder<WorkoutPlanVersionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutPlanVersionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<WorkoutPlanVersion>(
      where: where?.call(WorkoutPlanVersion.t),
      orderBy: orderBy?.call(WorkoutPlanVersion.t),
      orderByList: orderByList?.call(WorkoutPlanVersion.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [WorkoutPlanVersion] by its [id] or null if no such row exists.
  Future<WorkoutPlanVersion?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<WorkoutPlanVersion>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [WorkoutPlanVersion]s in the list and returns the inserted rows.
  ///
  /// The returned [WorkoutPlanVersion]s will have their `id` fields set.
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
  Future<List<WorkoutPlanVersion>> insert(
    _is.DatabaseSession session,
    List<WorkoutPlanVersion> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<WorkoutPlanVersion>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [WorkoutPlanVersion] and returns the inserted row.
  ///
  /// The returned [WorkoutPlanVersion] will have its `id` field set.
  Future<WorkoutPlanVersion> insertRow(
    _is.DatabaseSession session,
    WorkoutPlanVersion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<WorkoutPlanVersion>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [WorkoutPlanVersion]s in the list and returns the resulting rows.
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
  /// The returned [WorkoutPlanVersion]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutPlanVersion>> upsert(
    _is.DatabaseSession session,
    List<WorkoutPlanVersion> rows, {
    required _is.ColumnSelections<WorkoutPlanVersionTable> conflictColumns,
    _is.ColumnSelections<WorkoutPlanVersionTable>? updateColumns,
    _is.WhereExpressionBuilder<WorkoutPlanVersionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<WorkoutPlanVersion>(
      rows,
      conflictColumns: conflictColumns(WorkoutPlanVersion.t),
      updateColumns: updateColumns?.call(WorkoutPlanVersion.t),
      updateWhere: updateWhere?.call(WorkoutPlanVersion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [WorkoutPlanVersion] and returns the resulting row.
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
  /// The returned [WorkoutPlanVersion] will have its `id` field set.
  Future<WorkoutPlanVersion?> upsertRow(
    _is.DatabaseSession session,
    WorkoutPlanVersion row, {
    required _is.ColumnSelections<WorkoutPlanVersionTable> conflictColumns,
    _is.ColumnSelections<WorkoutPlanVersionTable>? updateColumns,
    _is.WhereExpressionBuilder<WorkoutPlanVersionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<WorkoutPlanVersion>(
      row,
      conflictColumns: conflictColumns(WorkoutPlanVersion.t),
      updateColumns: updateColumns?.call(WorkoutPlanVersion.t),
      updateWhere: updateWhere?.call(WorkoutPlanVersion.t),
      transaction: transaction,
    );
  }

  /// Updates all [WorkoutPlanVersion]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutPlanVersion>> update(
    _is.DatabaseSession session,
    List<WorkoutPlanVersion> rows, {
    _is.ColumnSelections<WorkoutPlanVersionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<WorkoutPlanVersion>(
      rows,
      columns: columns?.call(WorkoutPlanVersion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [WorkoutPlanVersion]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<WorkoutPlanVersion> updateRow(
    _is.DatabaseSession session,
    WorkoutPlanVersion row, {
    _is.ColumnSelections<WorkoutPlanVersionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<WorkoutPlanVersion>(
      row,
      columns: columns?.call(WorkoutPlanVersion.t),
      transaction: transaction,
    );
  }

  /// Updates a single [WorkoutPlanVersion] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<WorkoutPlanVersion?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<WorkoutPlanVersionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<WorkoutPlanVersion>(
      id,
      columnValues: columnValues(WorkoutPlanVersion.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [WorkoutPlanVersion]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutPlanVersion>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<WorkoutPlanVersionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<WorkoutPlanVersionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutPlanVersionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutPlanVersionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<WorkoutPlanVersion>(
      columnValues: columnValues(WorkoutPlanVersion.t.updateTable),
      where: where(WorkoutPlanVersion.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WorkoutPlanVersion.t),
      orderByList: orderByList?.call(WorkoutPlanVersion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [WorkoutPlanVersion]s in the list and returns the deleted rows.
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
  Future<List<WorkoutPlanVersion>> delete(
    _is.DatabaseSession session,
    List<WorkoutPlanVersion> rows, {
    _is.OrderByBuilder<WorkoutPlanVersionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutPlanVersionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<WorkoutPlanVersion>(
      rows,
      orderBy: orderBy?.call(WorkoutPlanVersion.t),
      orderByList: orderByList?.call(WorkoutPlanVersion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [WorkoutPlanVersion].
  Future<WorkoutPlanVersion> deleteRow(
    _is.DatabaseSession session,
    WorkoutPlanVersion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<WorkoutPlanVersion>(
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
  Future<List<WorkoutPlanVersion>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WorkoutPlanVersionTable> where,
    _is.OrderByBuilder<WorkoutPlanVersionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutPlanVersionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<WorkoutPlanVersion>(
      where: where(WorkoutPlanVersion.t),
      orderBy: orderBy?.call(WorkoutPlanVersion.t),
      orderByList: orderByList?.call(WorkoutPlanVersion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutPlanVersionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<WorkoutPlanVersion>(
      where: where?.call(WorkoutPlanVersion.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [WorkoutPlanVersion] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WorkoutPlanVersionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<WorkoutPlanVersion>(
      where: where(WorkoutPlanVersion.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

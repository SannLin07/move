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

abstract class WorkoutTemplateVersion
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  WorkoutTemplateVersion._({
    this.id,
    required this.organizationId,
    this.authorMembershipId,
    required this.sourceId,
    required this.number,
    required this.title,
    required this.notes,
    required this.publishedAt,
  });

  factory WorkoutTemplateVersion({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    _is.UuidValue? authorMembershipId,
    required _is.UuidValue sourceId,
    required int number,
    required String title,
    required String notes,
    required DateTime publishedAt,
  }) = _WorkoutTemplateVersionImpl;

  factory WorkoutTemplateVersion.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return WorkoutTemplateVersion(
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

  static final t = WorkoutTemplateVersionTable();

  static const db = WorkoutTemplateVersionRepository._();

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

  /// Returns a shallow copy of this [WorkoutTemplateVersion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  WorkoutTemplateVersion copyWith({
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
      '__className__': 'WorkoutTemplateVersion',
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

  static WorkoutTemplateVersionInclude include() {
    return WorkoutTemplateVersionInclude._();
  }

  static WorkoutTemplateVersionIncludeList includeList({
    _is.WhereExpressionBuilder<WorkoutTemplateVersionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutTemplateVersionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutTemplateVersionTable>? orderByList,
    WorkoutTemplateVersionInclude? include,
  }) {
    return WorkoutTemplateVersionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WorkoutTemplateVersion.t),
      orderByList: orderByList?.call(WorkoutTemplateVersion.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkoutTemplateVersionImpl extends WorkoutTemplateVersion {
  _WorkoutTemplateVersionImpl({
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

  /// Returns a shallow copy of this [WorkoutTemplateVersion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  WorkoutTemplateVersion copyWith({
    Object? id = _Undefined,
    _is.UuidValue? organizationId,
    Object? authorMembershipId = _Undefined,
    _is.UuidValue? sourceId,
    int? number,
    String? title,
    String? notes,
    DateTime? publishedAt,
  }) {
    return WorkoutTemplateVersion(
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

class WorkoutTemplateVersionUpdateTable
    extends _is.UpdateTable<WorkoutTemplateVersionTable> {
  WorkoutTemplateVersionUpdateTable(super.table);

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

class WorkoutTemplateVersionTable extends _is.Table<_is.UuidValue?> {
  WorkoutTemplateVersionTable({super.tableRelation})
    : super(tableName: 'move_workout_template_version') {
    updateTable = WorkoutTemplateVersionUpdateTable(this);
    organizationId = _is.ColumnUuid('organizationId', this);
    authorMembershipId = _is.ColumnUuid('authorMembershipId', this);
    sourceId = _is.ColumnUuid('sourceId', this);
    number = _is.ColumnInt('number', this);
    title = _is.ColumnString('title', this);
    notes = _is.ColumnString('notes', this);
    publishedAt = _is.ColumnDateTime('publishedAt', this);
  }

  late final WorkoutTemplateVersionUpdateTable updateTable;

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

class WorkoutTemplateVersionInclude extends _is.IncludeObject {
  WorkoutTemplateVersionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => WorkoutTemplateVersion.t;
}

class WorkoutTemplateVersionIncludeList extends _is.IncludeList {
  WorkoutTemplateVersionIncludeList._({
    _is.WhereExpressionBuilder<WorkoutTemplateVersionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(WorkoutTemplateVersion.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => WorkoutTemplateVersion.t;
}

class WorkoutTemplateVersionRepository {
  const WorkoutTemplateVersionRepository._();

  /// Returns a list of [WorkoutTemplateVersion]s matching the given query parameters.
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
  Future<List<WorkoutTemplateVersion>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutTemplateVersionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutTemplateVersionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutTemplateVersionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<WorkoutTemplateVersion>(
      where: where?.call(WorkoutTemplateVersion.t),
      orderBy: orderBy?.call(WorkoutTemplateVersion.t),
      orderByList: orderByList?.call(WorkoutTemplateVersion.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [WorkoutTemplateVersion] matching the given query parameters.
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
  Future<WorkoutTemplateVersion?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutTemplateVersionTable>? where,
    int? offset,
    _is.OrderByBuilder<WorkoutTemplateVersionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutTemplateVersionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<WorkoutTemplateVersion>(
      where: where?.call(WorkoutTemplateVersion.t),
      orderBy: orderBy?.call(WorkoutTemplateVersion.t),
      orderByList: orderByList?.call(WorkoutTemplateVersion.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [WorkoutTemplateVersion] by its [id] or null if no such row exists.
  Future<WorkoutTemplateVersion?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<WorkoutTemplateVersion>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [WorkoutTemplateVersion]s in the list and returns the inserted rows.
  ///
  /// The returned [WorkoutTemplateVersion]s will have their `id` fields set.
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
  Future<List<WorkoutTemplateVersion>> insert(
    _is.DatabaseSession session,
    List<WorkoutTemplateVersion> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<WorkoutTemplateVersion>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [WorkoutTemplateVersion] and returns the inserted row.
  ///
  /// The returned [WorkoutTemplateVersion] will have its `id` field set.
  Future<WorkoutTemplateVersion> insertRow(
    _is.DatabaseSession session,
    WorkoutTemplateVersion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<WorkoutTemplateVersion>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [WorkoutTemplateVersion]s in the list and returns the resulting rows.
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
  /// The returned [WorkoutTemplateVersion]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutTemplateVersion>> upsert(
    _is.DatabaseSession session,
    List<WorkoutTemplateVersion> rows, {
    required _is.ColumnSelections<WorkoutTemplateVersionTable> conflictColumns,
    _is.ColumnSelections<WorkoutTemplateVersionTable>? updateColumns,
    _is.WhereExpressionBuilder<WorkoutTemplateVersionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<WorkoutTemplateVersion>(
      rows,
      conflictColumns: conflictColumns(WorkoutTemplateVersion.t),
      updateColumns: updateColumns?.call(WorkoutTemplateVersion.t),
      updateWhere: updateWhere?.call(WorkoutTemplateVersion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [WorkoutTemplateVersion] and returns the resulting row.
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
  /// The returned [WorkoutTemplateVersion] will have its `id` field set.
  Future<WorkoutTemplateVersion?> upsertRow(
    _is.DatabaseSession session,
    WorkoutTemplateVersion row, {
    required _is.ColumnSelections<WorkoutTemplateVersionTable> conflictColumns,
    _is.ColumnSelections<WorkoutTemplateVersionTable>? updateColumns,
    _is.WhereExpressionBuilder<WorkoutTemplateVersionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<WorkoutTemplateVersion>(
      row,
      conflictColumns: conflictColumns(WorkoutTemplateVersion.t),
      updateColumns: updateColumns?.call(WorkoutTemplateVersion.t),
      updateWhere: updateWhere?.call(WorkoutTemplateVersion.t),
      transaction: transaction,
    );
  }

  /// Updates all [WorkoutTemplateVersion]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutTemplateVersion>> update(
    _is.DatabaseSession session,
    List<WorkoutTemplateVersion> rows, {
    _is.ColumnSelections<WorkoutTemplateVersionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<WorkoutTemplateVersion>(
      rows,
      columns: columns?.call(WorkoutTemplateVersion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [WorkoutTemplateVersion]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<WorkoutTemplateVersion> updateRow(
    _is.DatabaseSession session,
    WorkoutTemplateVersion row, {
    _is.ColumnSelections<WorkoutTemplateVersionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<WorkoutTemplateVersion>(
      row,
      columns: columns?.call(WorkoutTemplateVersion.t),
      transaction: transaction,
    );
  }

  /// Updates a single [WorkoutTemplateVersion] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<WorkoutTemplateVersion?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<WorkoutTemplateVersionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<WorkoutTemplateVersion>(
      id,
      columnValues: columnValues(WorkoutTemplateVersion.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [WorkoutTemplateVersion]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutTemplateVersion>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<WorkoutTemplateVersionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<WorkoutTemplateVersionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutTemplateVersionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutTemplateVersionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<WorkoutTemplateVersion>(
      columnValues: columnValues(WorkoutTemplateVersion.t.updateTable),
      where: where(WorkoutTemplateVersion.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WorkoutTemplateVersion.t),
      orderByList: orderByList?.call(WorkoutTemplateVersion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [WorkoutTemplateVersion]s in the list and returns the deleted rows.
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
  Future<List<WorkoutTemplateVersion>> delete(
    _is.DatabaseSession session,
    List<WorkoutTemplateVersion> rows, {
    _is.OrderByBuilder<WorkoutTemplateVersionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutTemplateVersionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<WorkoutTemplateVersion>(
      rows,
      orderBy: orderBy?.call(WorkoutTemplateVersion.t),
      orderByList: orderByList?.call(WorkoutTemplateVersion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [WorkoutTemplateVersion].
  Future<WorkoutTemplateVersion> deleteRow(
    _is.DatabaseSession session,
    WorkoutTemplateVersion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<WorkoutTemplateVersion>(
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
  Future<List<WorkoutTemplateVersion>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WorkoutTemplateVersionTable> where,
    _is.OrderByBuilder<WorkoutTemplateVersionTable>? orderBy,
    _is.OrderByListBuilder<WorkoutTemplateVersionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<WorkoutTemplateVersion>(
      where: where(WorkoutTemplateVersion.t),
      orderBy: orderBy?.call(WorkoutTemplateVersion.t),
      orderByList: orderByList?.call(WorkoutTemplateVersion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutTemplateVersionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<WorkoutTemplateVersion>(
      where: where?.call(WorkoutTemplateVersion.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [WorkoutTemplateVersion] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WorkoutTemplateVersionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<WorkoutTemplateVersion>(
      where: where(WorkoutTemplateVersion.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

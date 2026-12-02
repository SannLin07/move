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

abstract class WorkoutTemplate
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  WorkoutTemplate._({
    this.id,
    required this.organizationId,
    this.authorMembershipId,
    required this.title,
    required this.version,
    required this.archived,
    required this.updatedAt,
  });

  factory WorkoutTemplate({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    _is.UuidValue? authorMembershipId,
    required String title,
    required int version,
    required bool archived,
    required DateTime updatedAt,
  }) = _WorkoutTemplateImpl;

  factory WorkoutTemplate.fromJson(Map<String, dynamic> jsonSerialization) {
    return WorkoutTemplate(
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

  static final t = WorkoutTemplateTable();

  static const db = WorkoutTemplateRepository._();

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

  /// Returns a shallow copy of this [WorkoutTemplate]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  WorkoutTemplate copyWith({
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
      '__className__': 'WorkoutTemplate',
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

  static WorkoutTemplateInclude include() {
    return WorkoutTemplateInclude._();
  }

  static WorkoutTemplateIncludeList includeList({
    _is.WhereExpressionBuilder<WorkoutTemplateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutTemplateTable>? orderBy,
    _is.OrderByListBuilder<WorkoutTemplateTable>? orderByList,
    WorkoutTemplateInclude? include,
  }) {
    return WorkoutTemplateIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WorkoutTemplate.t),
      orderByList: orderByList?.call(WorkoutTemplate.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkoutTemplateImpl extends WorkoutTemplate {
  _WorkoutTemplateImpl({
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

  /// Returns a shallow copy of this [WorkoutTemplate]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  WorkoutTemplate copyWith({
    Object? id = _Undefined,
    _is.UuidValue? organizationId,
    Object? authorMembershipId = _Undefined,
    String? title,
    int? version,
    bool? archived,
    DateTime? updatedAt,
  }) {
    return WorkoutTemplate(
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

class WorkoutTemplateUpdateTable extends _is.UpdateTable<WorkoutTemplateTable> {
  WorkoutTemplateUpdateTable(super.table);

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

class WorkoutTemplateTable extends _is.Table<_is.UuidValue?> {
  WorkoutTemplateTable({super.tableRelation})
    : super(tableName: 'move_workout_template') {
    updateTable = WorkoutTemplateUpdateTable(this);
    organizationId = _is.ColumnUuid('organizationId', this);
    authorMembershipId = _is.ColumnUuid('authorMembershipId', this);
    title = _is.ColumnString('title', this);
    version = _is.ColumnInt('version', this);
    archived = _is.ColumnBool('archived', this);
    updatedAt = _is.ColumnDateTime('updatedAt', this);
  }

  late final WorkoutTemplateUpdateTable updateTable;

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

class WorkoutTemplateInclude extends _is.IncludeObject {
  WorkoutTemplateInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => WorkoutTemplate.t;
}

class WorkoutTemplateIncludeList extends _is.IncludeList {
  WorkoutTemplateIncludeList._({
    _is.WhereExpressionBuilder<WorkoutTemplateTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(WorkoutTemplate.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => WorkoutTemplate.t;
}

class WorkoutTemplateRepository {
  const WorkoutTemplateRepository._();

  /// Returns a list of [WorkoutTemplate]s matching the given query parameters.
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
  Future<List<WorkoutTemplate>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutTemplateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutTemplateTable>? orderBy,
    _is.OrderByListBuilder<WorkoutTemplateTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<WorkoutTemplate>(
      where: where?.call(WorkoutTemplate.t),
      orderBy: orderBy?.call(WorkoutTemplate.t),
      orderByList: orderByList?.call(WorkoutTemplate.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [WorkoutTemplate] matching the given query parameters.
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
  Future<WorkoutTemplate?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutTemplateTable>? where,
    int? offset,
    _is.OrderByBuilder<WorkoutTemplateTable>? orderBy,
    _is.OrderByListBuilder<WorkoutTemplateTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<WorkoutTemplate>(
      where: where?.call(WorkoutTemplate.t),
      orderBy: orderBy?.call(WorkoutTemplate.t),
      orderByList: orderByList?.call(WorkoutTemplate.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [WorkoutTemplate] by its [id] or null if no such row exists.
  Future<WorkoutTemplate?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<WorkoutTemplate>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [WorkoutTemplate]s in the list and returns the inserted rows.
  ///
  /// The returned [WorkoutTemplate]s will have their `id` fields set.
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
  Future<List<WorkoutTemplate>> insert(
    _is.DatabaseSession session,
    List<WorkoutTemplate> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<WorkoutTemplate>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [WorkoutTemplate] and returns the inserted row.
  ///
  /// The returned [WorkoutTemplate] will have its `id` field set.
  Future<WorkoutTemplate> insertRow(
    _is.DatabaseSession session,
    WorkoutTemplate row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<WorkoutTemplate>(row, transaction: transaction);
  }

  /// Upserts all [WorkoutTemplate]s in the list and returns the resulting rows.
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
  /// The returned [WorkoutTemplate]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutTemplate>> upsert(
    _is.DatabaseSession session,
    List<WorkoutTemplate> rows, {
    required _is.ColumnSelections<WorkoutTemplateTable> conflictColumns,
    _is.ColumnSelections<WorkoutTemplateTable>? updateColumns,
    _is.WhereExpressionBuilder<WorkoutTemplateTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<WorkoutTemplate>(
      rows,
      conflictColumns: conflictColumns(WorkoutTemplate.t),
      updateColumns: updateColumns?.call(WorkoutTemplate.t),
      updateWhere: updateWhere?.call(WorkoutTemplate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [WorkoutTemplate] and returns the resulting row.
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
  /// The returned [WorkoutTemplate] will have its `id` field set.
  Future<WorkoutTemplate?> upsertRow(
    _is.DatabaseSession session,
    WorkoutTemplate row, {
    required _is.ColumnSelections<WorkoutTemplateTable> conflictColumns,
    _is.ColumnSelections<WorkoutTemplateTable>? updateColumns,
    _is.WhereExpressionBuilder<WorkoutTemplateTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<WorkoutTemplate>(
      row,
      conflictColumns: conflictColumns(WorkoutTemplate.t),
      updateColumns: updateColumns?.call(WorkoutTemplate.t),
      updateWhere: updateWhere?.call(WorkoutTemplate.t),
      transaction: transaction,
    );
  }

  /// Updates all [WorkoutTemplate]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutTemplate>> update(
    _is.DatabaseSession session,
    List<WorkoutTemplate> rows, {
    _is.ColumnSelections<WorkoutTemplateTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<WorkoutTemplate>(
      rows,
      columns: columns?.call(WorkoutTemplate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [WorkoutTemplate]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<WorkoutTemplate> updateRow(
    _is.DatabaseSession session,
    WorkoutTemplate row, {
    _is.ColumnSelections<WorkoutTemplateTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<WorkoutTemplate>(
      row,
      columns: columns?.call(WorkoutTemplate.t),
      transaction: transaction,
    );
  }

  /// Updates a single [WorkoutTemplate] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<WorkoutTemplate?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<WorkoutTemplateUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<WorkoutTemplate>(
      id,
      columnValues: columnValues(WorkoutTemplate.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [WorkoutTemplate]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutTemplate>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<WorkoutTemplateUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<WorkoutTemplateTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkoutTemplateTable>? orderBy,
    _is.OrderByListBuilder<WorkoutTemplateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<WorkoutTemplate>(
      columnValues: columnValues(WorkoutTemplate.t.updateTable),
      where: where(WorkoutTemplate.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WorkoutTemplate.t),
      orderByList: orderByList?.call(WorkoutTemplate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [WorkoutTemplate]s in the list and returns the deleted rows.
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
  Future<List<WorkoutTemplate>> delete(
    _is.DatabaseSession session,
    List<WorkoutTemplate> rows, {
    _is.OrderByBuilder<WorkoutTemplateTable>? orderBy,
    _is.OrderByListBuilder<WorkoutTemplateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<WorkoutTemplate>(
      rows,
      orderBy: orderBy?.call(WorkoutTemplate.t),
      orderByList: orderByList?.call(WorkoutTemplate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [WorkoutTemplate].
  Future<WorkoutTemplate> deleteRow(
    _is.DatabaseSession session,
    WorkoutTemplate row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<WorkoutTemplate>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WorkoutTemplate>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WorkoutTemplateTable> where,
    _is.OrderByBuilder<WorkoutTemplateTable>? orderBy,
    _is.OrderByListBuilder<WorkoutTemplateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<WorkoutTemplate>(
      where: where(WorkoutTemplate.t),
      orderBy: orderBy?.call(WorkoutTemplate.t),
      orderByList: orderByList?.call(WorkoutTemplate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkoutTemplateTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<WorkoutTemplate>(
      where: where?.call(WorkoutTemplate.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [WorkoutTemplate] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WorkoutTemplateTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<WorkoutTemplate>(
      where: where(WorkoutTemplate.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

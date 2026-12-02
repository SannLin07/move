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

abstract class ExerciseCategory
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  ExerciseCategory._({
    this.id,
    required this.organizationId,
    required this.name,
    required this.nameKey,
    required this.archived,
    required this.revision,
  });

  factory ExerciseCategory({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required String name,
    required String nameKey,
    required bool archived,
    required int revision,
  }) = _ExerciseCategoryImpl;

  factory ExerciseCategory.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExerciseCategory(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      organizationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['organizationId'],
      ),
      name: jsonSerialization['name'] as String,
      nameKey: jsonSerialization['nameKey'] as String,
      archived: _is.BoolJsonExtension.fromJson(jsonSerialization['archived']),
      revision: jsonSerialization['revision'] as int,
    );
  }

  static final t = ExerciseCategoryTable();

  static const db = ExerciseCategoryRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue organizationId;

  String name;

  String nameKey;

  bool archived;

  int revision;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [ExerciseCategory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ExerciseCategory copyWith({
    _is.UuidValue? id,
    _is.UuidValue? organizationId,
    String? name,
    String? nameKey,
    bool? archived,
    int? revision,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExerciseCategory',
      if (id != null) 'id': id?.toJson(),
      'organizationId': organizationId.toJson(),
      'name': name,
      'nameKey': nameKey,
      'archived': archived,
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static ExerciseCategoryInclude include() {
    return ExerciseCategoryInclude._();
  }

  static ExerciseCategoryIncludeList includeList({
    _is.WhereExpressionBuilder<ExerciseCategoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExerciseCategoryTable>? orderBy,
    _is.OrderByListBuilder<ExerciseCategoryTable>? orderByList,
    ExerciseCategoryInclude? include,
  }) {
    return ExerciseCategoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExerciseCategory.t),
      orderByList: orderByList?.call(ExerciseCategory.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExerciseCategoryImpl extends ExerciseCategory {
  _ExerciseCategoryImpl({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required String name,
    required String nameKey,
    required bool archived,
    required int revision,
  }) : super._(
         id: id,
         organizationId: organizationId,
         name: name,
         nameKey: nameKey,
         archived: archived,
         revision: revision,
       );

  /// Returns a shallow copy of this [ExerciseCategory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ExerciseCategory copyWith({
    Object? id = _Undefined,
    _is.UuidValue? organizationId,
    String? name,
    String? nameKey,
    bool? archived,
    int? revision,
  }) {
    return ExerciseCategory(
      id: id is _is.UuidValue? ? id : this.id,
      organizationId: organizationId ?? this.organizationId,
      name: name ?? this.name,
      nameKey: nameKey ?? this.nameKey,
      archived: archived ?? this.archived,
      revision: revision ?? this.revision,
    );
  }
}

class ExerciseCategoryUpdateTable
    extends _is.UpdateTable<ExerciseCategoryTable> {
  ExerciseCategoryUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> organizationId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.organizationId, value);

  _is.ColumnValue<String, String> name(String value) =>
      _is.ColumnValue(table.name, value);

  _is.ColumnValue<String, String> nameKey(String value) =>
      _is.ColumnValue(table.nameKey, value);

  _is.ColumnValue<bool, bool> archived(bool value) =>
      _is.ColumnValue(table.archived, value);

  _is.ColumnValue<int, int> revision(int value) =>
      _is.ColumnValue(table.revision, value);
}

class ExerciseCategoryTable extends _is.Table<_is.UuidValue?> {
  ExerciseCategoryTable({super.tableRelation})
    : super(tableName: 'move_exercise_category') {
    updateTable = ExerciseCategoryUpdateTable(this);
    organizationId = _is.ColumnUuid('organizationId', this);
    name = _is.ColumnString('name', this);
    nameKey = _is.ColumnString('nameKey', this);
    archived = _is.ColumnBool('archived', this);
    revision = _is.ColumnInt('revision', this);
  }

  late final ExerciseCategoryUpdateTable updateTable;

  late final _is.ColumnUuid organizationId;

  late final _is.ColumnString name;

  late final _is.ColumnString nameKey;

  late final _is.ColumnBool archived;

  late final _is.ColumnInt revision;

  @override
  List<_is.Column> get columns => [
    id,
    organizationId,
    name,
    nameKey,
    archived,
    revision,
  ];
}

class ExerciseCategoryInclude extends _is.IncludeObject {
  ExerciseCategoryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => ExerciseCategory.t;
}

class ExerciseCategoryIncludeList extends _is.IncludeList {
  ExerciseCategoryIncludeList._({
    _is.WhereExpressionBuilder<ExerciseCategoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ExerciseCategory.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => ExerciseCategory.t;
}

class ExerciseCategoryRepository {
  const ExerciseCategoryRepository._();

  /// Returns a list of [ExerciseCategory]s matching the given query parameters.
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
  Future<List<ExerciseCategory>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExerciseCategoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExerciseCategoryTable>? orderBy,
    _is.OrderByListBuilder<ExerciseCategoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ExerciseCategory>(
      where: where?.call(ExerciseCategory.t),
      orderBy: orderBy?.call(ExerciseCategory.t),
      orderByList: orderByList?.call(ExerciseCategory.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ExerciseCategory] matching the given query parameters.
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
  Future<ExerciseCategory?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExerciseCategoryTable>? where,
    int? offset,
    _is.OrderByBuilder<ExerciseCategoryTable>? orderBy,
    _is.OrderByListBuilder<ExerciseCategoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ExerciseCategory>(
      where: where?.call(ExerciseCategory.t),
      orderBy: orderBy?.call(ExerciseCategory.t),
      orderByList: orderByList?.call(ExerciseCategory.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ExerciseCategory] by its [id] or null if no such row exists.
  Future<ExerciseCategory?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ExerciseCategory>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ExerciseCategory]s in the list and returns the inserted rows.
  ///
  /// The returned [ExerciseCategory]s will have their `id` fields set.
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
  Future<List<ExerciseCategory>> insert(
    _is.DatabaseSession session,
    List<ExerciseCategory> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ExerciseCategory>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ExerciseCategory] and returns the inserted row.
  ///
  /// The returned [ExerciseCategory] will have its `id` field set.
  Future<ExerciseCategory> insertRow(
    _is.DatabaseSession session,
    ExerciseCategory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ExerciseCategory>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ExerciseCategory]s in the list and returns the resulting rows.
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
  /// The returned [ExerciseCategory]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExerciseCategory>> upsert(
    _is.DatabaseSession session,
    List<ExerciseCategory> rows, {
    required _is.ColumnSelections<ExerciseCategoryTable> conflictColumns,
    _is.ColumnSelections<ExerciseCategoryTable>? updateColumns,
    _is.WhereExpressionBuilder<ExerciseCategoryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ExerciseCategory>(
      rows,
      conflictColumns: conflictColumns(ExerciseCategory.t),
      updateColumns: updateColumns?.call(ExerciseCategory.t),
      updateWhere: updateWhere?.call(ExerciseCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ExerciseCategory] and returns the resulting row.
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
  /// The returned [ExerciseCategory] will have its `id` field set.
  Future<ExerciseCategory?> upsertRow(
    _is.DatabaseSession session,
    ExerciseCategory row, {
    required _is.ColumnSelections<ExerciseCategoryTable> conflictColumns,
    _is.ColumnSelections<ExerciseCategoryTable>? updateColumns,
    _is.WhereExpressionBuilder<ExerciseCategoryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ExerciseCategory>(
      row,
      conflictColumns: conflictColumns(ExerciseCategory.t),
      updateColumns: updateColumns?.call(ExerciseCategory.t),
      updateWhere: updateWhere?.call(ExerciseCategory.t),
      transaction: transaction,
    );
  }

  /// Updates all [ExerciseCategory]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExerciseCategory>> update(
    _is.DatabaseSession session,
    List<ExerciseCategory> rows, {
    _is.ColumnSelections<ExerciseCategoryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ExerciseCategory>(
      rows,
      columns: columns?.call(ExerciseCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ExerciseCategory]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ExerciseCategory> updateRow(
    _is.DatabaseSession session,
    ExerciseCategory row, {
    _is.ColumnSelections<ExerciseCategoryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ExerciseCategory>(
      row,
      columns: columns?.call(ExerciseCategory.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ExerciseCategory] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ExerciseCategory?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<ExerciseCategoryUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ExerciseCategory>(
      id,
      columnValues: columnValues(ExerciseCategory.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ExerciseCategory]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExerciseCategory>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ExerciseCategoryUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ExerciseCategoryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExerciseCategoryTable>? orderBy,
    _is.OrderByListBuilder<ExerciseCategoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ExerciseCategory>(
      columnValues: columnValues(ExerciseCategory.t.updateTable),
      where: where(ExerciseCategory.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExerciseCategory.t),
      orderByList: orderByList?.call(ExerciseCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ExerciseCategory]s in the list and returns the deleted rows.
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
  Future<List<ExerciseCategory>> delete(
    _is.DatabaseSession session,
    List<ExerciseCategory> rows, {
    _is.OrderByBuilder<ExerciseCategoryTable>? orderBy,
    _is.OrderByListBuilder<ExerciseCategoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ExerciseCategory>(
      rows,
      orderBy: orderBy?.call(ExerciseCategory.t),
      orderByList: orderByList?.call(ExerciseCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ExerciseCategory].
  Future<ExerciseCategory> deleteRow(
    _is.DatabaseSession session,
    ExerciseCategory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ExerciseCategory>(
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
  Future<List<ExerciseCategory>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExerciseCategoryTable> where,
    _is.OrderByBuilder<ExerciseCategoryTable>? orderBy,
    _is.OrderByListBuilder<ExerciseCategoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ExerciseCategory>(
      where: where(ExerciseCategory.t),
      orderBy: orderBy?.call(ExerciseCategory.t),
      orderByList: orderByList?.call(ExerciseCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExerciseCategoryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ExerciseCategory>(
      where: where?.call(ExerciseCategory.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ExerciseCategory] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExerciseCategoryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ExerciseCategory>(
      where: where(ExerciseCategory.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

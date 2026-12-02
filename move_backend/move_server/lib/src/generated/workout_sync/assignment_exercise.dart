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

abstract class AssignmentExercise
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  AssignmentExercise._({
    this.id,
    required this.organizationId,
    required this.assignmentId,
    required this.position,
    required this.name,
    this.exerciseId,
    this.instructions,
    this.equipment,
    this.mediaUrl,
    required this.sets,
    required this.target,
    required this.unit,
    required this.restSeconds,
  });

  factory AssignmentExercise({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required _is.UuidValue assignmentId,
    required int position,
    required String name,
    _is.UuidValue? exerciseId,
    String? instructions,
    String? equipment,
    String? mediaUrl,
    required int sets,
    required int target,
    required String unit,
    required int restSeconds,
  }) = _AssignmentExerciseImpl;

  factory AssignmentExercise.fromJson(Map<String, dynamic> jsonSerialization) {
    return AssignmentExercise(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      organizationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['organizationId'],
      ),
      assignmentId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['assignmentId'],
      ),
      position: jsonSerialization['position'] as int,
      name: jsonSerialization['name'] as String,
      exerciseId: jsonSerialization['exerciseId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['exerciseId'],
            ),
      instructions: jsonSerialization['instructions'] as String?,
      equipment: jsonSerialization['equipment'] as String?,
      mediaUrl: jsonSerialization['mediaUrl'] as String?,
      sets: jsonSerialization['sets'] as int,
      target: jsonSerialization['target'] as int,
      unit: jsonSerialization['unit'] as String,
      restSeconds: jsonSerialization['restSeconds'] as int,
    );
  }

  static final t = AssignmentExerciseTable();

  static const db = AssignmentExerciseRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue organizationId;

  _is.UuidValue assignmentId;

  int position;

  String name;

  _is.UuidValue? exerciseId;

  String? instructions;

  String? equipment;

  String? mediaUrl;

  int sets;

  int target;

  String unit;

  int restSeconds;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [AssignmentExercise]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AssignmentExercise copyWith({
    _is.UuidValue? id,
    _is.UuidValue? organizationId,
    _is.UuidValue? assignmentId,
    int? position,
    String? name,
    _is.UuidValue? exerciseId,
    String? instructions,
    String? equipment,
    String? mediaUrl,
    int? sets,
    int? target,
    String? unit,
    int? restSeconds,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssignmentExercise',
      if (id != null) 'id': id?.toJson(),
      'organizationId': organizationId.toJson(),
      'assignmentId': assignmentId.toJson(),
      'position': position,
      'name': name,
      if (exerciseId != null) 'exerciseId': exerciseId?.toJson(),
      if (instructions != null) 'instructions': instructions,
      if (equipment != null) 'equipment': equipment,
      if (mediaUrl != null) 'mediaUrl': mediaUrl,
      'sets': sets,
      'target': target,
      'unit': unit,
      'restSeconds': restSeconds,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static AssignmentExerciseInclude include() {
    return AssignmentExerciseInclude._();
  }

  static AssignmentExerciseIncludeList includeList({
    _is.WhereExpressionBuilder<AssignmentExerciseTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssignmentExerciseTable>? orderBy,
    _is.OrderByListBuilder<AssignmentExerciseTable>? orderByList,
    AssignmentExerciseInclude? include,
  }) {
    return AssignmentExerciseIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AssignmentExercise.t),
      orderByList: orderByList?.call(AssignmentExercise.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssignmentExerciseImpl extends AssignmentExercise {
  _AssignmentExerciseImpl({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required _is.UuidValue assignmentId,
    required int position,
    required String name,
    _is.UuidValue? exerciseId,
    String? instructions,
    String? equipment,
    String? mediaUrl,
    required int sets,
    required int target,
    required String unit,
    required int restSeconds,
  }) : super._(
         id: id,
         organizationId: organizationId,
         assignmentId: assignmentId,
         position: position,
         name: name,
         exerciseId: exerciseId,
         instructions: instructions,
         equipment: equipment,
         mediaUrl: mediaUrl,
         sets: sets,
         target: target,
         unit: unit,
         restSeconds: restSeconds,
       );

  /// Returns a shallow copy of this [AssignmentExercise]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AssignmentExercise copyWith({
    Object? id = _Undefined,
    _is.UuidValue? organizationId,
    _is.UuidValue? assignmentId,
    int? position,
    String? name,
    Object? exerciseId = _Undefined,
    Object? instructions = _Undefined,
    Object? equipment = _Undefined,
    Object? mediaUrl = _Undefined,
    int? sets,
    int? target,
    String? unit,
    int? restSeconds,
  }) {
    return AssignmentExercise(
      id: id is _is.UuidValue? ? id : this.id,
      organizationId: organizationId ?? this.organizationId,
      assignmentId: assignmentId ?? this.assignmentId,
      position: position ?? this.position,
      name: name ?? this.name,
      exerciseId: exerciseId is _is.UuidValue? ? exerciseId : this.exerciseId,
      instructions: instructions is String? ? instructions : this.instructions,
      equipment: equipment is String? ? equipment : this.equipment,
      mediaUrl: mediaUrl is String? ? mediaUrl : this.mediaUrl,
      sets: sets ?? this.sets,
      target: target ?? this.target,
      unit: unit ?? this.unit,
      restSeconds: restSeconds ?? this.restSeconds,
    );
  }
}

class AssignmentExerciseUpdateTable
    extends _is.UpdateTable<AssignmentExerciseTable> {
  AssignmentExerciseUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> organizationId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.organizationId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> assignmentId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.assignmentId, value);

  _is.ColumnValue<int, int> position(int value) =>
      _is.ColumnValue(table.position, value);

  _is.ColumnValue<String, String> name(String value) =>
      _is.ColumnValue(table.name, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> exerciseId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(table.exerciseId, value);

  _is.ColumnValue<String, String> instructions(String? value) =>
      _is.ColumnValue(table.instructions, value);

  _is.ColumnValue<String, String> equipment(String? value) =>
      _is.ColumnValue(table.equipment, value);

  _is.ColumnValue<String, String> mediaUrl(String? value) =>
      _is.ColumnValue(table.mediaUrl, value);

  _is.ColumnValue<int, int> sets(int value) =>
      _is.ColumnValue(table.sets, value);

  _is.ColumnValue<int, int> target(int value) =>
      _is.ColumnValue(table.target, value);

  _is.ColumnValue<String, String> unit(String value) =>
      _is.ColumnValue(table.unit, value);

  _is.ColumnValue<int, int> restSeconds(int value) =>
      _is.ColumnValue(table.restSeconds, value);
}

class AssignmentExerciseTable extends _is.Table<_is.UuidValue?> {
  AssignmentExerciseTable({super.tableRelation})
    : super(tableName: 'move_assignment_exercise') {
    updateTable = AssignmentExerciseUpdateTable(this);
    organizationId = _is.ColumnUuid('organizationId', this);
    assignmentId = _is.ColumnUuid('assignmentId', this);
    position = _is.ColumnInt('position', this);
    name = _is.ColumnString('name', this);
    exerciseId = _is.ColumnUuid('exerciseId', this);
    instructions = _is.ColumnString('instructions', this);
    equipment = _is.ColumnString('equipment', this);
    mediaUrl = _is.ColumnString('mediaUrl', this);
    sets = _is.ColumnInt('sets', this);
    target = _is.ColumnInt('target', this);
    unit = _is.ColumnString('unit', this);
    restSeconds = _is.ColumnInt('restSeconds', this);
  }

  late final AssignmentExerciseUpdateTable updateTable;

  late final _is.ColumnUuid organizationId;

  late final _is.ColumnUuid assignmentId;

  late final _is.ColumnInt position;

  late final _is.ColumnString name;

  late final _is.ColumnUuid exerciseId;

  late final _is.ColumnString instructions;

  late final _is.ColumnString equipment;

  late final _is.ColumnString mediaUrl;

  late final _is.ColumnInt sets;

  late final _is.ColumnInt target;

  late final _is.ColumnString unit;

  late final _is.ColumnInt restSeconds;

  @override
  List<_is.Column> get columns => [
    id,
    organizationId,
    assignmentId,
    position,
    name,
    exerciseId,
    instructions,
    equipment,
    mediaUrl,
    sets,
    target,
    unit,
    restSeconds,
  ];
}

class AssignmentExerciseInclude extends _is.IncludeObject {
  AssignmentExerciseInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => AssignmentExercise.t;
}

class AssignmentExerciseIncludeList extends _is.IncludeList {
  AssignmentExerciseIncludeList._({
    _is.WhereExpressionBuilder<AssignmentExerciseTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AssignmentExercise.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => AssignmentExercise.t;
}

class AssignmentExerciseRepository {
  const AssignmentExerciseRepository._();

  /// Returns a list of [AssignmentExercise]s matching the given query parameters.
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
  Future<List<AssignmentExercise>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssignmentExerciseTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssignmentExerciseTable>? orderBy,
    _is.OrderByListBuilder<AssignmentExerciseTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AssignmentExercise>(
      where: where?.call(AssignmentExercise.t),
      orderBy: orderBy?.call(AssignmentExercise.t),
      orderByList: orderByList?.call(AssignmentExercise.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [AssignmentExercise] matching the given query parameters.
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
  Future<AssignmentExercise?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssignmentExerciseTable>? where,
    int? offset,
    _is.OrderByBuilder<AssignmentExerciseTable>? orderBy,
    _is.OrderByListBuilder<AssignmentExerciseTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AssignmentExercise>(
      where: where?.call(AssignmentExercise.t),
      orderBy: orderBy?.call(AssignmentExercise.t),
      orderByList: orderByList?.call(AssignmentExercise.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AssignmentExercise] by its [id] or null if no such row exists.
  Future<AssignmentExercise?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AssignmentExercise>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AssignmentExercise]s in the list and returns the inserted rows.
  ///
  /// The returned [AssignmentExercise]s will have their `id` fields set.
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
  Future<List<AssignmentExercise>> insert(
    _is.DatabaseSession session,
    List<AssignmentExercise> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AssignmentExercise>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AssignmentExercise] and returns the inserted row.
  ///
  /// The returned [AssignmentExercise] will have its `id` field set.
  Future<AssignmentExercise> insertRow(
    _is.DatabaseSession session,
    AssignmentExercise row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AssignmentExercise>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AssignmentExercise]s in the list and returns the resulting rows.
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
  /// The returned [AssignmentExercise]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AssignmentExercise>> upsert(
    _is.DatabaseSession session,
    List<AssignmentExercise> rows, {
    required _is.ColumnSelections<AssignmentExerciseTable> conflictColumns,
    _is.ColumnSelections<AssignmentExerciseTable>? updateColumns,
    _is.WhereExpressionBuilder<AssignmentExerciseTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AssignmentExercise>(
      rows,
      conflictColumns: conflictColumns(AssignmentExercise.t),
      updateColumns: updateColumns?.call(AssignmentExercise.t),
      updateWhere: updateWhere?.call(AssignmentExercise.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AssignmentExercise] and returns the resulting row.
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
  /// The returned [AssignmentExercise] will have its `id` field set.
  Future<AssignmentExercise?> upsertRow(
    _is.DatabaseSession session,
    AssignmentExercise row, {
    required _is.ColumnSelections<AssignmentExerciseTable> conflictColumns,
    _is.ColumnSelections<AssignmentExerciseTable>? updateColumns,
    _is.WhereExpressionBuilder<AssignmentExerciseTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AssignmentExercise>(
      row,
      conflictColumns: conflictColumns(AssignmentExercise.t),
      updateColumns: updateColumns?.call(AssignmentExercise.t),
      updateWhere: updateWhere?.call(AssignmentExercise.t),
      transaction: transaction,
    );
  }

  /// Updates all [AssignmentExercise]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AssignmentExercise>> update(
    _is.DatabaseSession session,
    List<AssignmentExercise> rows, {
    _is.ColumnSelections<AssignmentExerciseTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AssignmentExercise>(
      rows,
      columns: columns?.call(AssignmentExercise.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AssignmentExercise]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AssignmentExercise> updateRow(
    _is.DatabaseSession session,
    AssignmentExercise row, {
    _is.ColumnSelections<AssignmentExerciseTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AssignmentExercise>(
      row,
      columns: columns?.call(AssignmentExercise.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AssignmentExercise] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AssignmentExercise?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<AssignmentExerciseUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AssignmentExercise>(
      id,
      columnValues: columnValues(AssignmentExercise.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AssignmentExercise]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AssignmentExercise>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AssignmentExerciseUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<AssignmentExerciseTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssignmentExerciseTable>? orderBy,
    _is.OrderByListBuilder<AssignmentExerciseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AssignmentExercise>(
      columnValues: columnValues(AssignmentExercise.t.updateTable),
      where: where(AssignmentExercise.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AssignmentExercise.t),
      orderByList: orderByList?.call(AssignmentExercise.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AssignmentExercise]s in the list and returns the deleted rows.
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
  Future<List<AssignmentExercise>> delete(
    _is.DatabaseSession session,
    List<AssignmentExercise> rows, {
    _is.OrderByBuilder<AssignmentExerciseTable>? orderBy,
    _is.OrderByListBuilder<AssignmentExerciseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AssignmentExercise>(
      rows,
      orderBy: orderBy?.call(AssignmentExercise.t),
      orderByList: orderByList?.call(AssignmentExercise.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AssignmentExercise].
  Future<AssignmentExercise> deleteRow(
    _is.DatabaseSession session,
    AssignmentExercise row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AssignmentExercise>(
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
  Future<List<AssignmentExercise>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AssignmentExerciseTable> where,
    _is.OrderByBuilder<AssignmentExerciseTable>? orderBy,
    _is.OrderByListBuilder<AssignmentExerciseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AssignmentExercise>(
      where: where(AssignmentExercise.t),
      orderBy: orderBy?.call(AssignmentExercise.t),
      orderByList: orderByList?.call(AssignmentExercise.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssignmentExerciseTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AssignmentExercise>(
      where: where?.call(AssignmentExercise.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AssignmentExercise] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AssignmentExerciseTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AssignmentExercise>(
      where: where(AssignmentExercise.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

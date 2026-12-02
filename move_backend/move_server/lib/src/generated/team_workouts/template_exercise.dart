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

abstract class TemplateExercise
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  TemplateExercise._({
    this.id,
    required this.organizationId,
    required this.versionId,
    required this.exerciseId,
    required this.position,
    required this.name,
    required this.instructions,
    required this.equipment,
    this.mediaUrl,
    required this.sets,
    required this.target,
    required this.unit,
    required this.restSeconds,
  });

  factory TemplateExercise({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required _is.UuidValue versionId,
    required _is.UuidValue exerciseId,
    required int position,
    required String name,
    required String instructions,
    required String equipment,
    String? mediaUrl,
    required int sets,
    required int target,
    required String unit,
    required int restSeconds,
  }) = _TemplateExerciseImpl;

  factory TemplateExercise.fromJson(Map<String, dynamic> jsonSerialization) {
    return TemplateExercise(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      organizationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['organizationId'],
      ),
      versionId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['versionId'],
      ),
      exerciseId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['exerciseId'],
      ),
      position: jsonSerialization['position'] as int,
      name: jsonSerialization['name'] as String,
      instructions: jsonSerialization['instructions'] as String,
      equipment: jsonSerialization['equipment'] as String,
      mediaUrl: jsonSerialization['mediaUrl'] as String?,
      sets: jsonSerialization['sets'] as int,
      target: jsonSerialization['target'] as int,
      unit: jsonSerialization['unit'] as String,
      restSeconds: jsonSerialization['restSeconds'] as int,
    );
  }

  static final t = TemplateExerciseTable();

  static const db = TemplateExerciseRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue organizationId;

  _is.UuidValue versionId;

  _is.UuidValue exerciseId;

  int position;

  String name;

  String instructions;

  String equipment;

  String? mediaUrl;

  int sets;

  int target;

  String unit;

  int restSeconds;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [TemplateExercise]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TemplateExercise copyWith({
    _is.UuidValue? id,
    _is.UuidValue? organizationId,
    _is.UuidValue? versionId,
    _is.UuidValue? exerciseId,
    int? position,
    String? name,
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
      '__className__': 'TemplateExercise',
      if (id != null) 'id': id?.toJson(),
      'organizationId': organizationId.toJson(),
      'versionId': versionId.toJson(),
      'exerciseId': exerciseId.toJson(),
      'position': position,
      'name': name,
      'instructions': instructions,
      'equipment': equipment,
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

  static TemplateExerciseInclude include() {
    return TemplateExerciseInclude._();
  }

  static TemplateExerciseIncludeList includeList({
    _is.WhereExpressionBuilder<TemplateExerciseTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TemplateExerciseTable>? orderBy,
    _is.OrderByListBuilder<TemplateExerciseTable>? orderByList,
    TemplateExerciseInclude? include,
  }) {
    return TemplateExerciseIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TemplateExercise.t),
      orderByList: orderByList?.call(TemplateExercise.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TemplateExerciseImpl extends TemplateExercise {
  _TemplateExerciseImpl({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required _is.UuidValue versionId,
    required _is.UuidValue exerciseId,
    required int position,
    required String name,
    required String instructions,
    required String equipment,
    String? mediaUrl,
    required int sets,
    required int target,
    required String unit,
    required int restSeconds,
  }) : super._(
         id: id,
         organizationId: organizationId,
         versionId: versionId,
         exerciseId: exerciseId,
         position: position,
         name: name,
         instructions: instructions,
         equipment: equipment,
         mediaUrl: mediaUrl,
         sets: sets,
         target: target,
         unit: unit,
         restSeconds: restSeconds,
       );

  /// Returns a shallow copy of this [TemplateExercise]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TemplateExercise copyWith({
    Object? id = _Undefined,
    _is.UuidValue? organizationId,
    _is.UuidValue? versionId,
    _is.UuidValue? exerciseId,
    int? position,
    String? name,
    String? instructions,
    String? equipment,
    Object? mediaUrl = _Undefined,
    int? sets,
    int? target,
    String? unit,
    int? restSeconds,
  }) {
    return TemplateExercise(
      id: id is _is.UuidValue? ? id : this.id,
      organizationId: organizationId ?? this.organizationId,
      versionId: versionId ?? this.versionId,
      exerciseId: exerciseId ?? this.exerciseId,
      position: position ?? this.position,
      name: name ?? this.name,
      instructions: instructions ?? this.instructions,
      equipment: equipment ?? this.equipment,
      mediaUrl: mediaUrl is String? ? mediaUrl : this.mediaUrl,
      sets: sets ?? this.sets,
      target: target ?? this.target,
      unit: unit ?? this.unit,
      restSeconds: restSeconds ?? this.restSeconds,
    );
  }
}

class TemplateExerciseUpdateTable
    extends _is.UpdateTable<TemplateExerciseTable> {
  TemplateExerciseUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> organizationId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.organizationId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> versionId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.versionId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> exerciseId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.exerciseId, value);

  _is.ColumnValue<int, int> position(int value) =>
      _is.ColumnValue(table.position, value);

  _is.ColumnValue<String, String> name(String value) =>
      _is.ColumnValue(table.name, value);

  _is.ColumnValue<String, String> instructions(String value) =>
      _is.ColumnValue(table.instructions, value);

  _is.ColumnValue<String, String> equipment(String value) =>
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

class TemplateExerciseTable extends _is.Table<_is.UuidValue?> {
  TemplateExerciseTable({super.tableRelation})
    : super(tableName: 'move_template_exercise') {
    updateTable = TemplateExerciseUpdateTable(this);
    organizationId = _is.ColumnUuid('organizationId', this);
    versionId = _is.ColumnUuid('versionId', this);
    exerciseId = _is.ColumnUuid('exerciseId', this);
    position = _is.ColumnInt('position', this);
    name = _is.ColumnString('name', this);
    instructions = _is.ColumnString('instructions', this);
    equipment = _is.ColumnString('equipment', this);
    mediaUrl = _is.ColumnString('mediaUrl', this);
    sets = _is.ColumnInt('sets', this);
    target = _is.ColumnInt('target', this);
    unit = _is.ColumnString('unit', this);
    restSeconds = _is.ColumnInt('restSeconds', this);
  }

  late final TemplateExerciseUpdateTable updateTable;

  late final _is.ColumnUuid organizationId;

  late final _is.ColumnUuid versionId;

  late final _is.ColumnUuid exerciseId;

  late final _is.ColumnInt position;

  late final _is.ColumnString name;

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
    versionId,
    exerciseId,
    position,
    name,
    instructions,
    equipment,
    mediaUrl,
    sets,
    target,
    unit,
    restSeconds,
  ];
}

class TemplateExerciseInclude extends _is.IncludeObject {
  TemplateExerciseInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => TemplateExercise.t;
}

class TemplateExerciseIncludeList extends _is.IncludeList {
  TemplateExerciseIncludeList._({
    _is.WhereExpressionBuilder<TemplateExerciseTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TemplateExercise.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => TemplateExercise.t;
}

class TemplateExerciseRepository {
  const TemplateExerciseRepository._();

  /// Returns a list of [TemplateExercise]s matching the given query parameters.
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
  Future<List<TemplateExercise>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TemplateExerciseTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TemplateExerciseTable>? orderBy,
    _is.OrderByListBuilder<TemplateExerciseTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TemplateExercise>(
      where: where?.call(TemplateExercise.t),
      orderBy: orderBy?.call(TemplateExercise.t),
      orderByList: orderByList?.call(TemplateExercise.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [TemplateExercise] matching the given query parameters.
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
  Future<TemplateExercise?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TemplateExerciseTable>? where,
    int? offset,
    _is.OrderByBuilder<TemplateExerciseTable>? orderBy,
    _is.OrderByListBuilder<TemplateExerciseTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TemplateExercise>(
      where: where?.call(TemplateExercise.t),
      orderBy: orderBy?.call(TemplateExercise.t),
      orderByList: orderByList?.call(TemplateExercise.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TemplateExercise] by its [id] or null if no such row exists.
  Future<TemplateExercise?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TemplateExercise>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TemplateExercise]s in the list and returns the inserted rows.
  ///
  /// The returned [TemplateExercise]s will have their `id` fields set.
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
  Future<List<TemplateExercise>> insert(
    _is.DatabaseSession session,
    List<TemplateExercise> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TemplateExercise>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TemplateExercise] and returns the inserted row.
  ///
  /// The returned [TemplateExercise] will have its `id` field set.
  Future<TemplateExercise> insertRow(
    _is.DatabaseSession session,
    TemplateExercise row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TemplateExercise>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TemplateExercise]s in the list and returns the resulting rows.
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
  /// The returned [TemplateExercise]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TemplateExercise>> upsert(
    _is.DatabaseSession session,
    List<TemplateExercise> rows, {
    required _is.ColumnSelections<TemplateExerciseTable> conflictColumns,
    _is.ColumnSelections<TemplateExerciseTable>? updateColumns,
    _is.WhereExpressionBuilder<TemplateExerciseTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TemplateExercise>(
      rows,
      conflictColumns: conflictColumns(TemplateExercise.t),
      updateColumns: updateColumns?.call(TemplateExercise.t),
      updateWhere: updateWhere?.call(TemplateExercise.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TemplateExercise] and returns the resulting row.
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
  /// The returned [TemplateExercise] will have its `id` field set.
  Future<TemplateExercise?> upsertRow(
    _is.DatabaseSession session,
    TemplateExercise row, {
    required _is.ColumnSelections<TemplateExerciseTable> conflictColumns,
    _is.ColumnSelections<TemplateExerciseTable>? updateColumns,
    _is.WhereExpressionBuilder<TemplateExerciseTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TemplateExercise>(
      row,
      conflictColumns: conflictColumns(TemplateExercise.t),
      updateColumns: updateColumns?.call(TemplateExercise.t),
      updateWhere: updateWhere?.call(TemplateExercise.t),
      transaction: transaction,
    );
  }

  /// Updates all [TemplateExercise]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TemplateExercise>> update(
    _is.DatabaseSession session,
    List<TemplateExercise> rows, {
    _is.ColumnSelections<TemplateExerciseTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TemplateExercise>(
      rows,
      columns: columns?.call(TemplateExercise.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TemplateExercise]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TemplateExercise> updateRow(
    _is.DatabaseSession session,
    TemplateExercise row, {
    _is.ColumnSelections<TemplateExerciseTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TemplateExercise>(
      row,
      columns: columns?.call(TemplateExercise.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TemplateExercise] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TemplateExercise?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<TemplateExerciseUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TemplateExercise>(
      id,
      columnValues: columnValues(TemplateExercise.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TemplateExercise]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TemplateExercise>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TemplateExerciseUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<TemplateExerciseTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TemplateExerciseTable>? orderBy,
    _is.OrderByListBuilder<TemplateExerciseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TemplateExercise>(
      columnValues: columnValues(TemplateExercise.t.updateTable),
      where: where(TemplateExercise.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TemplateExercise.t),
      orderByList: orderByList?.call(TemplateExercise.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TemplateExercise]s in the list and returns the deleted rows.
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
  Future<List<TemplateExercise>> delete(
    _is.DatabaseSession session,
    List<TemplateExercise> rows, {
    _is.OrderByBuilder<TemplateExerciseTable>? orderBy,
    _is.OrderByListBuilder<TemplateExerciseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TemplateExercise>(
      rows,
      orderBy: orderBy?.call(TemplateExercise.t),
      orderByList: orderByList?.call(TemplateExercise.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TemplateExercise].
  Future<TemplateExercise> deleteRow(
    _is.DatabaseSession session,
    TemplateExercise row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TemplateExercise>(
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
  Future<List<TemplateExercise>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TemplateExerciseTable> where,
    _is.OrderByBuilder<TemplateExerciseTable>? orderBy,
    _is.OrderByListBuilder<TemplateExerciseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TemplateExercise>(
      where: where(TemplateExercise.t),
      orderBy: orderBy?.call(TemplateExercise.t),
      orderByList: orderByList?.call(TemplateExercise.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TemplateExerciseTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TemplateExercise>(
      where: where?.call(TemplateExercise.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TemplateExercise] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TemplateExerciseTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TemplateExercise>(
      where: where(TemplateExercise.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

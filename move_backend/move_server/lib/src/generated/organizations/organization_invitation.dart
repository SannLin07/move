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
import '../organizations/invitation_status.dart' as _i31rl5n9;
import '../organizations/organization_role.dart' as _i7lt49m3;

abstract class OrganizationInvitation
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  OrganizationInvitation._({
    this.id,
    required this.organizationId,
    required this.email,
    required this.role,
    required this.status,
    this.tokenHash,
    required this.expiresAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OrganizationInvitation({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required String email,
    required _i7lt49m3.OrganizationRole role,
    required _i31rl5n9.InvitationStatus status,
    String? tokenHash,
    required DateTime expiresAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _OrganizationInvitationImpl;

  factory OrganizationInvitation.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return OrganizationInvitation(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      organizationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['organizationId'],
      ),
      email: jsonSerialization['email'] as String,
      role: _i7lt49m3.OrganizationRole.fromJson(
        (jsonSerialization['role'] as String),
      ),
      status: _i31rl5n9.InvitationStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      tokenHash: jsonSerialization['tokenHash'] as String?,
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = OrganizationInvitationTable();

  static const db = OrganizationInvitationRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue organizationId;

  String email;

  _i7lt49m3.OrganizationRole role;

  _i31rl5n9.InvitationStatus status;

  String? tokenHash;

  DateTime expiresAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [OrganizationInvitation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  OrganizationInvitation copyWith({
    _is.UuidValue? id,
    _is.UuidValue? organizationId,
    String? email,
    _i7lt49m3.OrganizationRole? role,
    _i31rl5n9.InvitationStatus? status,
    String? tokenHash,
    DateTime? expiresAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrganizationInvitation',
      if (id != null) 'id': id?.toJson(),
      'organizationId': organizationId.toJson(),
      'email': email,
      'role': role.toJson(),
      'status': status.toJson(),
      if (tokenHash != null) 'tokenHash': tokenHash,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static OrganizationInvitationInclude include() {
    return OrganizationInvitationInclude._();
  }

  static OrganizationInvitationIncludeList includeList({
    _is.WhereExpressionBuilder<OrganizationInvitationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganizationInvitationTable>? orderBy,
    _is.OrderByListBuilder<OrganizationInvitationTable>? orderByList,
    OrganizationInvitationInclude? include,
  }) {
    return OrganizationInvitationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OrganizationInvitation.t),
      orderByList: orderByList?.call(OrganizationInvitation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OrganizationInvitationImpl extends OrganizationInvitation {
  _OrganizationInvitationImpl({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required String email,
    required _i7lt49m3.OrganizationRole role,
    required _i31rl5n9.InvitationStatus status,
    String? tokenHash,
    required DateTime expiresAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         organizationId: organizationId,
         email: email,
         role: role,
         status: status,
         tokenHash: tokenHash,
         expiresAt: expiresAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [OrganizationInvitation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  OrganizationInvitation copyWith({
    Object? id = _Undefined,
    _is.UuidValue? organizationId,
    String? email,
    _i7lt49m3.OrganizationRole? role,
    _i31rl5n9.InvitationStatus? status,
    Object? tokenHash = _Undefined,
    DateTime? expiresAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrganizationInvitation(
      id: id is _is.UuidValue? ? id : this.id,
      organizationId: organizationId ?? this.organizationId,
      email: email ?? this.email,
      role: role ?? this.role,
      status: status ?? this.status,
      tokenHash: tokenHash is String? ? tokenHash : this.tokenHash,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class OrganizationInvitationUpdateTable
    extends _is.UpdateTable<OrganizationInvitationTable> {
  OrganizationInvitationUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> organizationId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.organizationId, value);

  _is.ColumnValue<String, String> email(String value) =>
      _is.ColumnValue(table.email, value);

  _is.ColumnValue<_i7lt49m3.OrganizationRole, _i7lt49m3.OrganizationRole> role(
    _i7lt49m3.OrganizationRole value,
  ) => _is.ColumnValue(table.role, value);

  _is.ColumnValue<_i31rl5n9.InvitationStatus, _i31rl5n9.InvitationStatus>
  status(_i31rl5n9.InvitationStatus value) =>
      _is.ColumnValue(table.status, value);

  _is.ColumnValue<String, String> tokenHash(String? value) =>
      _is.ColumnValue(table.tokenHash, value);

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(table.expiresAt, value);

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(table.createdAt, value);

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(table.updatedAt, value);
}

class OrganizationInvitationTable extends _is.Table<_is.UuidValue?> {
  OrganizationInvitationTable({super.tableRelation})
    : super(tableName: 'move_organization_invitation') {
    updateTable = OrganizationInvitationUpdateTable(this);
    organizationId = _is.ColumnUuid('organizationId', this);
    email = _is.ColumnString('email', this);
    role = _is.ColumnEnum('role', this, _is.EnumSerialization.byName);
    status = _is.ColumnEnum('status', this, _is.EnumSerialization.byName);
    tokenHash = _is.ColumnString('tokenHash', this);
    expiresAt = _is.ColumnDateTime('expiresAt', this);
    createdAt = _is.ColumnDateTime('createdAt', this);
    updatedAt = _is.ColumnDateTime('updatedAt', this);
  }

  late final OrganizationInvitationUpdateTable updateTable;

  late final _is.ColumnUuid organizationId;

  late final _is.ColumnString email;

  late final _is.ColumnEnum<_i7lt49m3.OrganizationRole> role;

  late final _is.ColumnEnum<_i31rl5n9.InvitationStatus> status;

  late final _is.ColumnString tokenHash;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    organizationId,
    email,
    role,
    status,
    tokenHash,
    expiresAt,
    createdAt,
    updatedAt,
  ];
}

class OrganizationInvitationInclude extends _is.IncludeObject {
  OrganizationInvitationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => OrganizationInvitation.t;
}

class OrganizationInvitationIncludeList extends _is.IncludeList {
  OrganizationInvitationIncludeList._({
    _is.WhereExpressionBuilder<OrganizationInvitationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(OrganizationInvitation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => OrganizationInvitation.t;
}

class OrganizationInvitationRepository {
  const OrganizationInvitationRepository._();

  /// Returns a list of [OrganizationInvitation]s matching the given query parameters.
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
  Future<List<OrganizationInvitation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganizationInvitationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganizationInvitationTable>? orderBy,
    _is.OrderByListBuilder<OrganizationInvitationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<OrganizationInvitation>(
      where: where?.call(OrganizationInvitation.t),
      orderBy: orderBy?.call(OrganizationInvitation.t),
      orderByList: orderByList?.call(OrganizationInvitation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [OrganizationInvitation] matching the given query parameters.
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
  Future<OrganizationInvitation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganizationInvitationTable>? where,
    int? offset,
    _is.OrderByBuilder<OrganizationInvitationTable>? orderBy,
    _is.OrderByListBuilder<OrganizationInvitationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<OrganizationInvitation>(
      where: where?.call(OrganizationInvitation.t),
      orderBy: orderBy?.call(OrganizationInvitation.t),
      orderByList: orderByList?.call(OrganizationInvitation.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [OrganizationInvitation] by its [id] or null if no such row exists.
  Future<OrganizationInvitation?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<OrganizationInvitation>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [OrganizationInvitation]s in the list and returns the inserted rows.
  ///
  /// The returned [OrganizationInvitation]s will have their `id` fields set.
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
  Future<List<OrganizationInvitation>> insert(
    _is.DatabaseSession session,
    List<OrganizationInvitation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<OrganizationInvitation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [OrganizationInvitation] and returns the inserted row.
  ///
  /// The returned [OrganizationInvitation] will have its `id` field set.
  Future<OrganizationInvitation> insertRow(
    _is.DatabaseSession session,
    OrganizationInvitation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<OrganizationInvitation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [OrganizationInvitation]s in the list and returns the resulting rows.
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
  /// The returned [OrganizationInvitation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganizationInvitation>> upsert(
    _is.DatabaseSession session,
    List<OrganizationInvitation> rows, {
    required _is.ColumnSelections<OrganizationInvitationTable> conflictColumns,
    _is.ColumnSelections<OrganizationInvitationTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganizationInvitationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<OrganizationInvitation>(
      rows,
      conflictColumns: conflictColumns(OrganizationInvitation.t),
      updateColumns: updateColumns?.call(OrganizationInvitation.t),
      updateWhere: updateWhere?.call(OrganizationInvitation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [OrganizationInvitation] and returns the resulting row.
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
  /// The returned [OrganizationInvitation] will have its `id` field set.
  Future<OrganizationInvitation?> upsertRow(
    _is.DatabaseSession session,
    OrganizationInvitation row, {
    required _is.ColumnSelections<OrganizationInvitationTable> conflictColumns,
    _is.ColumnSelections<OrganizationInvitationTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganizationInvitationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<OrganizationInvitation>(
      row,
      conflictColumns: conflictColumns(OrganizationInvitation.t),
      updateColumns: updateColumns?.call(OrganizationInvitation.t),
      updateWhere: updateWhere?.call(OrganizationInvitation.t),
      transaction: transaction,
    );
  }

  /// Updates all [OrganizationInvitation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganizationInvitation>> update(
    _is.DatabaseSession session,
    List<OrganizationInvitation> rows, {
    _is.ColumnSelections<OrganizationInvitationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<OrganizationInvitation>(
      rows,
      columns: columns?.call(OrganizationInvitation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [OrganizationInvitation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<OrganizationInvitation> updateRow(
    _is.DatabaseSession session,
    OrganizationInvitation row, {
    _is.ColumnSelections<OrganizationInvitationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<OrganizationInvitation>(
      row,
      columns: columns?.call(OrganizationInvitation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OrganizationInvitation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<OrganizationInvitation?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<OrganizationInvitationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<OrganizationInvitation>(
      id,
      columnValues: columnValues(OrganizationInvitation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [OrganizationInvitation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganizationInvitation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OrganizationInvitationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<OrganizationInvitationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganizationInvitationTable>? orderBy,
    _is.OrderByListBuilder<OrganizationInvitationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<OrganizationInvitation>(
      columnValues: columnValues(OrganizationInvitation.t.updateTable),
      where: where(OrganizationInvitation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OrganizationInvitation.t),
      orderByList: orderByList?.call(OrganizationInvitation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [OrganizationInvitation]s in the list and returns the deleted rows.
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
  Future<List<OrganizationInvitation>> delete(
    _is.DatabaseSession session,
    List<OrganizationInvitation> rows, {
    _is.OrderByBuilder<OrganizationInvitationTable>? orderBy,
    _is.OrderByListBuilder<OrganizationInvitationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<OrganizationInvitation>(
      rows,
      orderBy: orderBy?.call(OrganizationInvitation.t),
      orderByList: orderByList?.call(OrganizationInvitation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [OrganizationInvitation].
  Future<OrganizationInvitation> deleteRow(
    _is.DatabaseSession session,
    OrganizationInvitation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<OrganizationInvitation>(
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
  Future<List<OrganizationInvitation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganizationInvitationTable> where,
    _is.OrderByBuilder<OrganizationInvitationTable>? orderBy,
    _is.OrderByListBuilder<OrganizationInvitationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<OrganizationInvitation>(
      where: where(OrganizationInvitation.t),
      orderBy: orderBy?.call(OrganizationInvitation.t),
      orderByList: orderByList?.call(OrganizationInvitation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganizationInvitationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<OrganizationInvitation>(
      where: where?.call(OrganizationInvitation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [OrganizationInvitation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganizationInvitationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<OrganizationInvitation>(
      where: where(OrganizationInvitation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

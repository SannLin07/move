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
import '../organizations/membership_status.dart' as _iixbsbp7;
import '../organizations/organization_role.dart' as _i7lt49m3;

abstract class OrganizationMembership
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  OrganizationMembership._({
    this.id,
    required this.organizationId,
    required this.userProfileId,
    required this.role,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OrganizationMembership({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required _is.UuidValue userProfileId,
    required _i7lt49m3.OrganizationRole role,
    required _iixbsbp7.MembershipStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _OrganizationMembershipImpl;

  factory OrganizationMembership.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return OrganizationMembership(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      organizationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['organizationId'],
      ),
      userProfileId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['userProfileId'],
      ),
      role: _i7lt49m3.OrganizationRole.fromJson(
        (jsonSerialization['role'] as String),
      ),
      status: _iixbsbp7.MembershipStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = OrganizationMembershipTable();

  static const db = OrganizationMembershipRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue organizationId;

  _is.UuidValue userProfileId;

  _i7lt49m3.OrganizationRole role;

  _iixbsbp7.MembershipStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [OrganizationMembership]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  OrganizationMembership copyWith({
    _is.UuidValue? id,
    _is.UuidValue? organizationId,
    _is.UuidValue? userProfileId,
    _i7lt49m3.OrganizationRole? role,
    _iixbsbp7.MembershipStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrganizationMembership',
      if (id != null) 'id': id?.toJson(),
      'organizationId': organizationId.toJson(),
      'userProfileId': userProfileId.toJson(),
      'role': role.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static OrganizationMembershipInclude include() {
    return OrganizationMembershipInclude._();
  }

  static OrganizationMembershipIncludeList includeList({
    _is.WhereExpressionBuilder<OrganizationMembershipTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganizationMembershipTable>? orderBy,
    _is.OrderByListBuilder<OrganizationMembershipTable>? orderByList,
    OrganizationMembershipInclude? include,
  }) {
    return OrganizationMembershipIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OrganizationMembership.t),
      orderByList: orderByList?.call(OrganizationMembership.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OrganizationMembershipImpl extends OrganizationMembership {
  _OrganizationMembershipImpl({
    _is.UuidValue? id,
    required _is.UuidValue organizationId,
    required _is.UuidValue userProfileId,
    required _i7lt49m3.OrganizationRole role,
    required _iixbsbp7.MembershipStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         organizationId: organizationId,
         userProfileId: userProfileId,
         role: role,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [OrganizationMembership]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  OrganizationMembership copyWith({
    Object? id = _Undefined,
    _is.UuidValue? organizationId,
    _is.UuidValue? userProfileId,
    _i7lt49m3.OrganizationRole? role,
    _iixbsbp7.MembershipStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrganizationMembership(
      id: id is _is.UuidValue? ? id : this.id,
      organizationId: organizationId ?? this.organizationId,
      userProfileId: userProfileId ?? this.userProfileId,
      role: role ?? this.role,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class OrganizationMembershipUpdateTable
    extends _is.UpdateTable<OrganizationMembershipTable> {
  OrganizationMembershipUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> organizationId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.organizationId, value);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userProfileId(
    _is.UuidValue value,
  ) => _is.ColumnValue(table.userProfileId, value);

  _is.ColumnValue<_i7lt49m3.OrganizationRole, _i7lt49m3.OrganizationRole> role(
    _i7lt49m3.OrganizationRole value,
  ) => _is.ColumnValue(table.role, value);

  _is.ColumnValue<_iixbsbp7.MembershipStatus, _iixbsbp7.MembershipStatus>
  status(_iixbsbp7.MembershipStatus value) =>
      _is.ColumnValue(table.status, value);

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(table.createdAt, value);

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(table.updatedAt, value);
}

class OrganizationMembershipTable extends _is.Table<_is.UuidValue?> {
  OrganizationMembershipTable({super.tableRelation})
    : super(tableName: 'move_organization_membership') {
    updateTable = OrganizationMembershipUpdateTable(this);
    organizationId = _is.ColumnUuid('organizationId', this);
    userProfileId = _is.ColumnUuid('userProfileId', this);
    role = _is.ColumnEnum('role', this, _is.EnumSerialization.byName);
    status = _is.ColumnEnum('status', this, _is.EnumSerialization.byName);
    createdAt = _is.ColumnDateTime('createdAt', this);
    updatedAt = _is.ColumnDateTime('updatedAt', this);
  }

  late final OrganizationMembershipUpdateTable updateTable;

  late final _is.ColumnUuid organizationId;

  late final _is.ColumnUuid userProfileId;

  late final _is.ColumnEnum<_i7lt49m3.OrganizationRole> role;

  late final _is.ColumnEnum<_iixbsbp7.MembershipStatus> status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    organizationId,
    userProfileId,
    role,
    status,
    createdAt,
    updatedAt,
  ];
}

class OrganizationMembershipInclude extends _is.IncludeObject {
  OrganizationMembershipInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => OrganizationMembership.t;
}

class OrganizationMembershipIncludeList extends _is.IncludeList {
  OrganizationMembershipIncludeList._({
    _is.WhereExpressionBuilder<OrganizationMembershipTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(OrganizationMembership.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => OrganizationMembership.t;
}

class OrganizationMembershipRepository {
  const OrganizationMembershipRepository._();

  /// Returns a list of [OrganizationMembership]s matching the given query parameters.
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
  Future<List<OrganizationMembership>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganizationMembershipTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganizationMembershipTable>? orderBy,
    _is.OrderByListBuilder<OrganizationMembershipTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<OrganizationMembership>(
      where: where?.call(OrganizationMembership.t),
      orderBy: orderBy?.call(OrganizationMembership.t),
      orderByList: orderByList?.call(OrganizationMembership.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [OrganizationMembership] matching the given query parameters.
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
  Future<OrganizationMembership?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganizationMembershipTable>? where,
    int? offset,
    _is.OrderByBuilder<OrganizationMembershipTable>? orderBy,
    _is.OrderByListBuilder<OrganizationMembershipTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<OrganizationMembership>(
      where: where?.call(OrganizationMembership.t),
      orderBy: orderBy?.call(OrganizationMembership.t),
      orderByList: orderByList?.call(OrganizationMembership.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [OrganizationMembership] by its [id] or null if no such row exists.
  Future<OrganizationMembership?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<OrganizationMembership>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [OrganizationMembership]s in the list and returns the inserted rows.
  ///
  /// The returned [OrganizationMembership]s will have their `id` fields set.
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
  Future<List<OrganizationMembership>> insert(
    _is.DatabaseSession session,
    List<OrganizationMembership> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<OrganizationMembership>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [OrganizationMembership] and returns the inserted row.
  ///
  /// The returned [OrganizationMembership] will have its `id` field set.
  Future<OrganizationMembership> insertRow(
    _is.DatabaseSession session,
    OrganizationMembership row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<OrganizationMembership>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [OrganizationMembership]s in the list and returns the resulting rows.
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
  /// The returned [OrganizationMembership]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganizationMembership>> upsert(
    _is.DatabaseSession session,
    List<OrganizationMembership> rows, {
    required _is.ColumnSelections<OrganizationMembershipTable> conflictColumns,
    _is.ColumnSelections<OrganizationMembershipTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganizationMembershipTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<OrganizationMembership>(
      rows,
      conflictColumns: conflictColumns(OrganizationMembership.t),
      updateColumns: updateColumns?.call(OrganizationMembership.t),
      updateWhere: updateWhere?.call(OrganizationMembership.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [OrganizationMembership] and returns the resulting row.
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
  /// The returned [OrganizationMembership] will have its `id` field set.
  Future<OrganizationMembership?> upsertRow(
    _is.DatabaseSession session,
    OrganizationMembership row, {
    required _is.ColumnSelections<OrganizationMembershipTable> conflictColumns,
    _is.ColumnSelections<OrganizationMembershipTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganizationMembershipTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<OrganizationMembership>(
      row,
      conflictColumns: conflictColumns(OrganizationMembership.t),
      updateColumns: updateColumns?.call(OrganizationMembership.t),
      updateWhere: updateWhere?.call(OrganizationMembership.t),
      transaction: transaction,
    );
  }

  /// Updates all [OrganizationMembership]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganizationMembership>> update(
    _is.DatabaseSession session,
    List<OrganizationMembership> rows, {
    _is.ColumnSelections<OrganizationMembershipTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<OrganizationMembership>(
      rows,
      columns: columns?.call(OrganizationMembership.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [OrganizationMembership]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<OrganizationMembership> updateRow(
    _is.DatabaseSession session,
    OrganizationMembership row, {
    _is.ColumnSelections<OrganizationMembershipTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<OrganizationMembership>(
      row,
      columns: columns?.call(OrganizationMembership.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OrganizationMembership] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<OrganizationMembership?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<OrganizationMembershipUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<OrganizationMembership>(
      id,
      columnValues: columnValues(OrganizationMembership.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [OrganizationMembership]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganizationMembership>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OrganizationMembershipUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<OrganizationMembershipTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganizationMembershipTable>? orderBy,
    _is.OrderByListBuilder<OrganizationMembershipTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<OrganizationMembership>(
      columnValues: columnValues(OrganizationMembership.t.updateTable),
      where: where(OrganizationMembership.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OrganizationMembership.t),
      orderByList: orderByList?.call(OrganizationMembership.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [OrganizationMembership]s in the list and returns the deleted rows.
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
  Future<List<OrganizationMembership>> delete(
    _is.DatabaseSession session,
    List<OrganizationMembership> rows, {
    _is.OrderByBuilder<OrganizationMembershipTable>? orderBy,
    _is.OrderByListBuilder<OrganizationMembershipTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<OrganizationMembership>(
      rows,
      orderBy: orderBy?.call(OrganizationMembership.t),
      orderByList: orderByList?.call(OrganizationMembership.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [OrganizationMembership].
  Future<OrganizationMembership> deleteRow(
    _is.DatabaseSession session,
    OrganizationMembership row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<OrganizationMembership>(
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
  Future<List<OrganizationMembership>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganizationMembershipTable> where,
    _is.OrderByBuilder<OrganizationMembershipTable>? orderBy,
    _is.OrderByListBuilder<OrganizationMembershipTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<OrganizationMembership>(
      where: where(OrganizationMembership.t),
      orderBy: orderBy?.call(OrganizationMembership.t),
      orderByList: orderByList?.call(OrganizationMembership.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganizationMembershipTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<OrganizationMembership>(
      where: where?.call(OrganizationMembership.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [OrganizationMembership] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganizationMembershipTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<OrganizationMembership>(
      where: where(OrganizationMembership.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gh_database.dart';

// ignore_for_file: type=lint
class $LikedUsersTable extends LikedUsers
    with TableInfo<$LikedUsersTable, LikedUser> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LikedUsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _avatarUrlMeta = const VerificationMeta(
    'avatarUrl',
  );
  @override
  late final GeneratedColumn<String> avatarUrl = GeneratedColumn<String>(
    'avatar_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [username, avatarUrl, type];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'liked_users';
  @override
  VerificationContext validateIntegrity(
    Insertable<LikedUser> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('avatar_url')) {
      context.handle(
        _avatarUrlMeta,
        avatarUrl.isAcceptableOrUnknown(data['avatar_url']!, _avatarUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_avatarUrlMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {username};
  @override
  LikedUser map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LikedUser(
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      avatarUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_url'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
    );
  }

  @override
  $LikedUsersTable createAlias(String alias) {
    return $LikedUsersTable(attachedDatabase, alias);
  }
}

class LikedUser extends DataClass implements Insertable<LikedUser> {
  final String username;
  final String avatarUrl;
  final String type;
  const LikedUser({
    required this.username,
    required this.avatarUrl,
    required this.type,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['username'] = Variable<String>(username);
    map['avatar_url'] = Variable<String>(avatarUrl);
    map['type'] = Variable<String>(type);
    return map;
  }

  LikedUsersCompanion toCompanion(bool nullToAbsent) {
    return LikedUsersCompanion(
      username: Value(username),
      avatarUrl: Value(avatarUrl),
      type: Value(type),
    );
  }

  factory LikedUser.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LikedUser(
      username: serializer.fromJson<String>(json['username']),
      avatarUrl: serializer.fromJson<String>(json['avatarUrl']),
      type: serializer.fromJson<String>(json['type']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'username': serializer.toJson<String>(username),
      'avatarUrl': serializer.toJson<String>(avatarUrl),
      'type': serializer.toJson<String>(type),
    };
  }

  LikedUser copyWith({String? username, String? avatarUrl, String? type}) =>
      LikedUser(
        username: username ?? this.username,
        avatarUrl: avatarUrl ?? this.avatarUrl,
        type: type ?? this.type,
      );
  LikedUser copyWithCompanion(LikedUsersCompanion data) {
    return LikedUser(
      username: data.username.present ? data.username.value : this.username,
      avatarUrl: data.avatarUrl.present ? data.avatarUrl.value : this.avatarUrl,
      type: data.type.present ? data.type.value : this.type,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LikedUser(')
          ..write('username: $username, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(username, avatarUrl, type);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LikedUser &&
          other.username == this.username &&
          other.avatarUrl == this.avatarUrl &&
          other.type == this.type);
}

class LikedUsersCompanion extends UpdateCompanion<LikedUser> {
  final Value<String> username;
  final Value<String> avatarUrl;
  final Value<String> type;
  final Value<int> rowid;
  const LikedUsersCompanion({
    this.username = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    this.type = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LikedUsersCompanion.insert({
    required String username,
    required String avatarUrl,
    required String type,
    this.rowid = const Value.absent(),
  }) : username = Value(username),
       avatarUrl = Value(avatarUrl),
       type = Value(type);
  static Insertable<LikedUser> custom({
    Expression<String>? username,
    Expression<String>? avatarUrl,
    Expression<String>? type,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (username != null) 'username': username,
      if (avatarUrl != null) 'avatar_url': avatarUrl,
      if (type != null) 'type': type,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LikedUsersCompanion copyWith({
    Value<String>? username,
    Value<String>? avatarUrl,
    Value<String>? type,
    Value<int>? rowid,
  }) {
    return LikedUsersCompanion(
      username: username ?? this.username,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      type: type ?? this.type,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (avatarUrl.present) {
      map['avatar_url'] = Variable<String>(avatarUrl.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LikedUsersCompanion(')
          ..write('username: $username, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('type: $type, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SearchHistoryModelTable extends SearchHistoryModel
    with TableInfo<$SearchHistoryModelTable, SearchHistoryModelData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SearchHistoryModelTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _queryMeta = const VerificationMeta('query');
  @override
  late final GeneratedColumn<String> query = GeneratedColumn<String>(
    'query',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [query];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'search_history_model';
  @override
  VerificationContext validateIntegrity(
    Insertable<SearchHistoryModelData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('query')) {
      context.handle(
        _queryMeta,
        query.isAcceptableOrUnknown(data['query']!, _queryMeta),
      );
    } else if (isInserting) {
      context.missing(_queryMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {query};
  @override
  SearchHistoryModelData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SearchHistoryModelData(
      query: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}query'],
      )!,
    );
  }

  @override
  $SearchHistoryModelTable createAlias(String alias) {
    return $SearchHistoryModelTable(attachedDatabase, alias);
  }
}

class SearchHistoryModelData extends DataClass
    implements Insertable<SearchHistoryModelData> {
  final String query;
  const SearchHistoryModelData({required this.query});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['query'] = Variable<String>(query);
    return map;
  }

  SearchHistoryModelCompanion toCompanion(bool nullToAbsent) {
    return SearchHistoryModelCompanion(query: Value(query));
  }

  factory SearchHistoryModelData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SearchHistoryModelData(
      query: serializer.fromJson<String>(json['query']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{'query': serializer.toJson<String>(query)};
  }

  SearchHistoryModelData copyWith({String? query}) =>
      SearchHistoryModelData(query: query ?? this.query);
  SearchHistoryModelData copyWithCompanion(SearchHistoryModelCompanion data) {
    return SearchHistoryModelData(
      query: data.query.present ? data.query.value : this.query,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SearchHistoryModelData(')
          ..write('query: $query')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => query.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SearchHistoryModelData && other.query == this.query);
}

class SearchHistoryModelCompanion
    extends UpdateCompanion<SearchHistoryModelData> {
  final Value<String> query;
  final Value<int> rowid;
  const SearchHistoryModelCompanion({
    this.query = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SearchHistoryModelCompanion.insert({
    required String query,
    this.rowid = const Value.absent(),
  }) : query = Value(query);
  static Insertable<SearchHistoryModelData> custom({
    Expression<String>? query,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (query != null) 'query': query,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SearchHistoryModelCompanion copyWith({
    Value<String>? query,
    Value<int>? rowid,
  }) {
    return SearchHistoryModelCompanion(
      query: query ?? this.query,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (query.present) {
      map['query'] = Variable<String>(query.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SearchHistoryModelCompanion(')
          ..write('query: $query, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$GHDatabase extends GeneratedDatabase {
  _$GHDatabase(QueryExecutor e) : super(e);
  $GHDatabaseManager get managers => $GHDatabaseManager(this);
  late final $LikedUsersTable likedUsers = $LikedUsersTable(this);
  late final $SearchHistoryModelTable searchHistoryModel =
      $SearchHistoryModelTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    likedUsers,
    searchHistoryModel,
  ];
}

typedef $$LikedUsersTableCreateCompanionBuilder =
    LikedUsersCompanion Function({
      required String username,
      required String avatarUrl,
      required String type,
      Value<int> rowid,
    });
typedef $$LikedUsersTableUpdateCompanionBuilder =
    LikedUsersCompanion Function({
      Value<String> username,
      Value<String> avatarUrl,
      Value<String> type,
      Value<int> rowid,
    });

class $$LikedUsersTableFilterComposer
    extends Composer<_$GHDatabase, $LikedUsersTable> {
  $$LikedUsersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarUrl => $composableBuilder(
    column: $table.avatarUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LikedUsersTableOrderingComposer
    extends Composer<_$GHDatabase, $LikedUsersTable> {
  $$LikedUsersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarUrl => $composableBuilder(
    column: $table.avatarUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LikedUsersTableAnnotationComposer
    extends Composer<_$GHDatabase, $LikedUsersTable> {
  $$LikedUsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get avatarUrl =>
      $composableBuilder(column: $table.avatarUrl, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);
}

class $$LikedUsersTableTableManager
    extends
        RootTableManager<
          _$GHDatabase,
          $LikedUsersTable,
          LikedUser,
          $$LikedUsersTableFilterComposer,
          $$LikedUsersTableOrderingComposer,
          $$LikedUsersTableAnnotationComposer,
          $$LikedUsersTableCreateCompanionBuilder,
          $$LikedUsersTableUpdateCompanionBuilder,
          (
            LikedUser,
            BaseReferences<_$GHDatabase, $LikedUsersTable, LikedUser>,
          ),
          LikedUser,
          PrefetchHooks Function()
        > {
  $$LikedUsersTableTableManager(_$GHDatabase db, $LikedUsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LikedUsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LikedUsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LikedUsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> username = const Value.absent(),
                Value<String> avatarUrl = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LikedUsersCompanion(
                username: username,
                avatarUrl: avatarUrl,
                type: type,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String username,
                required String avatarUrl,
                required String type,
                Value<int> rowid = const Value.absent(),
              }) => LikedUsersCompanion.insert(
                username: username,
                avatarUrl: avatarUrl,
                type: type,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LikedUsersTableProcessedTableManager =
    ProcessedTableManager<
      _$GHDatabase,
      $LikedUsersTable,
      LikedUser,
      $$LikedUsersTableFilterComposer,
      $$LikedUsersTableOrderingComposer,
      $$LikedUsersTableAnnotationComposer,
      $$LikedUsersTableCreateCompanionBuilder,
      $$LikedUsersTableUpdateCompanionBuilder,
      (LikedUser, BaseReferences<_$GHDatabase, $LikedUsersTable, LikedUser>),
      LikedUser,
      PrefetchHooks Function()
    >;
typedef $$SearchHistoryModelTableCreateCompanionBuilder =
    SearchHistoryModelCompanion Function({
      required String query,
      Value<int> rowid,
    });
typedef $$SearchHistoryModelTableUpdateCompanionBuilder =
    SearchHistoryModelCompanion Function({
      Value<String> query,
      Value<int> rowid,
    });

class $$SearchHistoryModelTableFilterComposer
    extends Composer<_$GHDatabase, $SearchHistoryModelTable> {
  $$SearchHistoryModelTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get query => $composableBuilder(
    column: $table.query,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SearchHistoryModelTableOrderingComposer
    extends Composer<_$GHDatabase, $SearchHistoryModelTable> {
  $$SearchHistoryModelTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get query => $composableBuilder(
    column: $table.query,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SearchHistoryModelTableAnnotationComposer
    extends Composer<_$GHDatabase, $SearchHistoryModelTable> {
  $$SearchHistoryModelTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get query =>
      $composableBuilder(column: $table.query, builder: (column) => column);
}

class $$SearchHistoryModelTableTableManager
    extends
        RootTableManager<
          _$GHDatabase,
          $SearchHistoryModelTable,
          SearchHistoryModelData,
          $$SearchHistoryModelTableFilterComposer,
          $$SearchHistoryModelTableOrderingComposer,
          $$SearchHistoryModelTableAnnotationComposer,
          $$SearchHistoryModelTableCreateCompanionBuilder,
          $$SearchHistoryModelTableUpdateCompanionBuilder,
          (
            SearchHistoryModelData,
            BaseReferences<
              _$GHDatabase,
              $SearchHistoryModelTable,
              SearchHistoryModelData
            >,
          ),
          SearchHistoryModelData,
          PrefetchHooks Function()
        > {
  $$SearchHistoryModelTableTableManager(
    _$GHDatabase db,
    $SearchHistoryModelTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SearchHistoryModelTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SearchHistoryModelTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SearchHistoryModelTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> query = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SearchHistoryModelCompanion(query: query, rowid: rowid),
          createCompanionCallback:
              ({
                required String query,
                Value<int> rowid = const Value.absent(),
              }) => SearchHistoryModelCompanion.insert(
                query: query,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SearchHistoryModelTableProcessedTableManager =
    ProcessedTableManager<
      _$GHDatabase,
      $SearchHistoryModelTable,
      SearchHistoryModelData,
      $$SearchHistoryModelTableFilterComposer,
      $$SearchHistoryModelTableOrderingComposer,
      $$SearchHistoryModelTableAnnotationComposer,
      $$SearchHistoryModelTableCreateCompanionBuilder,
      $$SearchHistoryModelTableUpdateCompanionBuilder,
      (
        SearchHistoryModelData,
        BaseReferences<
          _$GHDatabase,
          $SearchHistoryModelTable,
          SearchHistoryModelData
        >,
      ),
      SearchHistoryModelData,
      PrefetchHooks Function()
    >;

class $GHDatabaseManager {
  final _$GHDatabase _db;
  $GHDatabaseManager(this._db);
  $$LikedUsersTableTableManager get likedUsers =>
      $$LikedUsersTableTableManager(_db, _db.likedUsers);
  $$SearchHistoryModelTableTableManager get searchHistoryModel =>
      $$SearchHistoryModelTableTableManager(_db, _db.searchHistoryModel);
}

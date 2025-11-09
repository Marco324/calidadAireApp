// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $MyCitiesTable extends MyCities with TableInfo<$MyCitiesTable, MyCity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MyCitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _cityNameMeta = const VerificationMeta(
    'cityName',
  );
  @override
  late final GeneratedColumn<String> cityName = GeneratedColumn<String>(
    'movie_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _countryMeta = const VerificationMeta(
    'country',
  );
  @override
  late final GeneratedColumn<String> country = GeneratedColumn<String>(
    'country',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
    'lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lonMeta = const VerificationMeta('lon');
  @override
  late final GeneratedColumn<double> lon = GeneratedColumn<double>(
    'lon',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cityName,
    country,
    state,
    lat,
    lon,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'my_cities';
  @override
  VerificationContext validateIntegrity(
    Insertable<MyCity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('movie_id')) {
      context.handle(
        _cityNameMeta,
        cityName.isAcceptableOrUnknown(data['movie_id']!, _cityNameMeta),
      );
    } else if (isInserting) {
      context.missing(_cityNameMeta);
    }
    if (data.containsKey('country')) {
      context.handle(
        _countryMeta,
        country.isAcceptableOrUnknown(data['country']!, _countryMeta),
      );
    } else if (isInserting) {
      context.missing(_countryMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('lat')) {
      context.handle(
        _latMeta,
        lat.isAcceptableOrUnknown(data['lat']!, _latMeta),
      );
    } else if (isInserting) {
      context.missing(_latMeta);
    }
    if (data.containsKey('lon')) {
      context.handle(
        _lonMeta,
        lon.isAcceptableOrUnknown(data['lon']!, _lonMeta),
      );
    } else if (isInserting) {
      context.missing(_lonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MyCity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MyCity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      cityName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}movie_id'],
      )!,
      country: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      )!,
      lon: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lon'],
      )!,
    );
  }

  @override
  $MyCitiesTable createAlias(String alias) {
    return $MyCitiesTable(attachedDatabase, alias);
  }
}

class MyCity extends DataClass implements Insertable<MyCity> {
  final int id;
  final String cityName;
  final String country;
  final String state;
  final double lat;
  final double lon;
  const MyCity({
    required this.id,
    required this.cityName,
    required this.country,
    required this.state,
    required this.lat,
    required this.lon,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['movie_id'] = Variable<String>(cityName);
    map['country'] = Variable<String>(country);
    map['state'] = Variable<String>(state);
    map['lat'] = Variable<double>(lat);
    map['lon'] = Variable<double>(lon);
    return map;
  }

  MyCitiesCompanion toCompanion(bool nullToAbsent) {
    return MyCitiesCompanion(
      id: Value(id),
      cityName: Value(cityName),
      country: Value(country),
      state: Value(state),
      lat: Value(lat),
      lon: Value(lon),
    );
  }

  factory MyCity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MyCity(
      id: serializer.fromJson<int>(json['id']),
      cityName: serializer.fromJson<String>(json['cityName']),
      country: serializer.fromJson<String>(json['country']),
      state: serializer.fromJson<String>(json['state']),
      lat: serializer.fromJson<double>(json['lat']),
      lon: serializer.fromJson<double>(json['lon']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cityName': serializer.toJson<String>(cityName),
      'country': serializer.toJson<String>(country),
      'state': serializer.toJson<String>(state),
      'lat': serializer.toJson<double>(lat),
      'lon': serializer.toJson<double>(lon),
    };
  }

  MyCity copyWith({
    int? id,
    String? cityName,
    String? country,
    String? state,
    double? lat,
    double? lon,
  }) => MyCity(
    id: id ?? this.id,
    cityName: cityName ?? this.cityName,
    country: country ?? this.country,
    state: state ?? this.state,
    lat: lat ?? this.lat,
    lon: lon ?? this.lon,
  );
  MyCity copyWithCompanion(MyCitiesCompanion data) {
    return MyCity(
      id: data.id.present ? data.id.value : this.id,
      cityName: data.cityName.present ? data.cityName.value : this.cityName,
      country: data.country.present ? data.country.value : this.country,
      state: data.state.present ? data.state.value : this.state,
      lat: data.lat.present ? data.lat.value : this.lat,
      lon: data.lon.present ? data.lon.value : this.lon,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MyCity(')
          ..write('id: $id, ')
          ..write('cityName: $cityName, ')
          ..write('country: $country, ')
          ..write('state: $state, ')
          ..write('lat: $lat, ')
          ..write('lon: $lon')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, cityName, country, state, lat, lon);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MyCity &&
          other.id == this.id &&
          other.cityName == this.cityName &&
          other.country == this.country &&
          other.state == this.state &&
          other.lat == this.lat &&
          other.lon == this.lon);
}

class MyCitiesCompanion extends UpdateCompanion<MyCity> {
  final Value<int> id;
  final Value<String> cityName;
  final Value<String> country;
  final Value<String> state;
  final Value<double> lat;
  final Value<double> lon;
  const MyCitiesCompanion({
    this.id = const Value.absent(),
    this.cityName = const Value.absent(),
    this.country = const Value.absent(),
    this.state = const Value.absent(),
    this.lat = const Value.absent(),
    this.lon = const Value.absent(),
  });
  MyCitiesCompanion.insert({
    this.id = const Value.absent(),
    required String cityName,
    required String country,
    required String state,
    required double lat,
    required double lon,
  }) : cityName = Value(cityName),
       country = Value(country),
       state = Value(state),
       lat = Value(lat),
       lon = Value(lon);
  static Insertable<MyCity> custom({
    Expression<int>? id,
    Expression<String>? cityName,
    Expression<String>? country,
    Expression<String>? state,
    Expression<double>? lat,
    Expression<double>? lon,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cityName != null) 'movie_id': cityName,
      if (country != null) 'country': country,
      if (state != null) 'state': state,
      if (lat != null) 'lat': lat,
      if (lon != null) 'lon': lon,
    });
  }

  MyCitiesCompanion copyWith({
    Value<int>? id,
    Value<String>? cityName,
    Value<String>? country,
    Value<String>? state,
    Value<double>? lat,
    Value<double>? lon,
  }) {
    return MyCitiesCompanion(
      id: id ?? this.id,
      cityName: cityName ?? this.cityName,
      country: country ?? this.country,
      state: state ?? this.state,
      lat: lat ?? this.lat,
      lon: lon ?? this.lon,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cityName.present) {
      map['movie_id'] = Variable<String>(cityName.value);
    }
    if (country.present) {
      map['country'] = Variable<String>(country.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lon.present) {
      map['lon'] = Variable<double>(lon.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MyCitiesCompanion(')
          ..write('id: $id, ')
          ..write('cityName: $cityName, ')
          ..write('country: $country, ')
          ..write('state: $state, ')
          ..write('lat: $lat, ')
          ..write('lon: $lon')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MyCitiesTable myCities = $MyCitiesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [myCities];
}

typedef $$MyCitiesTableCreateCompanionBuilder =
    MyCitiesCompanion Function({
      Value<int> id,
      required String cityName,
      required String country,
      required String state,
      required double lat,
      required double lon,
    });
typedef $$MyCitiesTableUpdateCompanionBuilder =
    MyCitiesCompanion Function({
      Value<int> id,
      Value<String> cityName,
      Value<String> country,
      Value<String> state,
      Value<double> lat,
      Value<double> lon,
    });

class $$MyCitiesTableFilterComposer
    extends Composer<_$AppDatabase, $MyCitiesTable> {
  $$MyCitiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cityName => $composableBuilder(
    column: $table.cityName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lon => $composableBuilder(
    column: $table.lon,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MyCitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $MyCitiesTable> {
  $$MyCitiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cityName => $composableBuilder(
    column: $table.cityName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lon => $composableBuilder(
    column: $table.lon,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MyCitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MyCitiesTable> {
  $$MyCitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cityName =>
      $composableBuilder(column: $table.cityName, builder: (column) => column);

  GeneratedColumn<String> get country =>
      $composableBuilder(column: $table.country, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lon =>
      $composableBuilder(column: $table.lon, builder: (column) => column);
}

class $$MyCitiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MyCitiesTable,
          MyCity,
          $$MyCitiesTableFilterComposer,
          $$MyCitiesTableOrderingComposer,
          $$MyCitiesTableAnnotationComposer,
          $$MyCitiesTableCreateCompanionBuilder,
          $$MyCitiesTableUpdateCompanionBuilder,
          (MyCity, BaseReferences<_$AppDatabase, $MyCitiesTable, MyCity>),
          MyCity,
          PrefetchHooks Function()
        > {
  $$MyCitiesTableTableManager(_$AppDatabase db, $MyCitiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MyCitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MyCitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MyCitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> cityName = const Value.absent(),
                Value<String> country = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<double> lat = const Value.absent(),
                Value<double> lon = const Value.absent(),
              }) => MyCitiesCompanion(
                id: id,
                cityName: cityName,
                country: country,
                state: state,
                lat: lat,
                lon: lon,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String cityName,
                required String country,
                required String state,
                required double lat,
                required double lon,
              }) => MyCitiesCompanion.insert(
                id: id,
                cityName: cityName,
                country: country,
                state: state,
                lat: lat,
                lon: lon,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MyCitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MyCitiesTable,
      MyCity,
      $$MyCitiesTableFilterComposer,
      $$MyCitiesTableOrderingComposer,
      $$MyCitiesTableAnnotationComposer,
      $$MyCitiesTableCreateCompanionBuilder,
      $$MyCitiesTableUpdateCompanionBuilder,
      (MyCity, BaseReferences<_$AppDatabase, $MyCitiesTable, MyCity>),
      MyCity,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MyCitiesTableTableManager get myCities =>
      $$MyCitiesTableTableManager(_db, _db.myCities);
}

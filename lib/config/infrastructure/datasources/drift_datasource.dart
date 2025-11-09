import 'package:drift/drift.dart';
import 'package:samuelon/config/database/database.dart';
import 'package:samuelon/config/domain/datasources/my_cities_datasource.dart';
import 'package:samuelon/config/domain/entities/city.dart';

class DriftDatasource extends MyCitiesDatasource {
  final AppDatabase database;

  DriftDatasource([AppDatabase? databaseToUse])
    : database = databaseToUse ?? db;
  @override
  Future<void> deleteCity(int id) async {
    final deleteQuery = database.delete(database.myCities)
      ..where((table) => table.id.equals(id));

    await deleteQuery.go();

    return;
  }

  @override
  Future<List<City>> getMyCitiesList() async {
    final query = (database.select(database.myCities)
      ..orderBy([
        (t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc),
      ]));

    final myCitiesRow = await query.get();

    final myCities = myCitiesRow
        .map(
          (city) => City(
            id: city.id,
            name: city.cityName,
            lat: city.lat,
            lon: city.lon,
            country: city.country,
            state: city.state,
          ),
        )
        .toList();

    return myCities;
  }

  @override
  Future<City> saveCity(City city) async {
    final id = await database
        .into(database.myCities)
        .insert(
          MyCitiesCompanion.insert(
            cityName: city.name,
            lat: city.lat,
            lon: city.lon,
            country: city.country,
            state: city.state,
          ),
        );

    // Devuelve una copia de City con el id asignado
    return city.copyWith(id: id);
  }
}

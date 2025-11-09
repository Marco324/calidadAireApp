import 'package:samuelon/config/domain/datasources/my_cities_datasource.dart';
import 'package:samuelon/config/domain/entities/city.dart';
import 'package:samuelon/config/domain/repositories/my_cities_repository.dart';

class MyCitiesRepositoryImpl extends MyCitiesRepository {
  final MyCitiesDatasource datasource;

  MyCitiesRepositoryImpl(this.datasource);
  @override
  Future<void> deleteCity(int id) {
    return datasource.deleteCity(id);
  }

  @override
  Future<List<City>> getMyCitiesList() {
    return datasource.getMyCitiesList();
  }

  @override
  Future<void> saveCity(City city) {
    return datasource.saveCity(city);
  }
  
}
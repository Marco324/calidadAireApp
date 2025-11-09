import 'package:geolocator/geolocator.dart';
import 'package:samuelon/config/domain/datasources/city_datasource.dart';
import 'package:samuelon/config/domain/entities/city.dart';
import 'package:samuelon/config/domain/repositories/city_repository.dart';

class CityRepositoryImpl extends CityRepository {
  final CityDatasource cityDatasource;

  CityRepositoryImpl(this.cityDatasource);

  @override
  Future<City> getCity(Position position) {
    return cityDatasource.getCity(position);
  }
  
  @override
  Future<List<City>> getSearchCities(String cityName) {
    return cityDatasource.getSearchCities(cityName);
  }
  
}
import 'package:geolocator/geolocator.dart';
import 'package:samuelon/config/domain/entities/city.dart';

abstract class CityDatasource {
  Future <City> getCity(Position position);

  Future <List<City>> getSearchCities(String cityName);

}
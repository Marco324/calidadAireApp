import 'package:samuelon/config/domain/entities/city.dart';

abstract class MyCitiesDatasource {
  Future <List<City>> getMyCitiesList();

  Future <City> saveCity(City city);
  Future <void> deleteCity(int id);
}
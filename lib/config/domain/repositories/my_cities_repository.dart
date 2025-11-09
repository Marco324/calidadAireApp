import 'package:samuelon/config/domain/entities/city.dart';

abstract class MyCitiesRepository {
  Future <List<City>> getMyCitiesList();

  Future<void> saveCity(City city);
  
  Future<void> deleteCity(int id);

}
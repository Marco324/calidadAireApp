import 'package:samuelon/config/domain/datasources/air_quality_datasource.dart';
import 'package:samuelon/config/domain/entities/air_quality.dart';
import 'package:samuelon/config/domain/entities/city.dart';
import 'package:samuelon/config/domain/repositories/air_quality_repository.dart';

class AirQualityRepositoryImpl extends AirQualityRepository {
  final AirQualityDatasource airQualityDatasource;

  AirQualityRepositoryImpl(this.airQualityDatasource);

  @override
  Future<AirQuality> getAirQualityByName(City city) {
    return airQualityDatasource.getAirQualityByName(city);
  }
  
}
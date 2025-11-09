import 'package:samuelon/config/domain/entities/air_quality.dart';
import 'package:samuelon/config/domain/entities/city.dart';

abstract class AirQualityDatasource {
  Future <AirQuality> getAirQualityByName(City city);

  
}
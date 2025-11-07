import 'package:samuelon/config/domain/entities/air_quality.dart';
import 'package:samuelon/config/domain/entities/city.dart';

abstract class AirQualityRepository {
  Future <AirQuality> getAirQualityByName(City city);
}
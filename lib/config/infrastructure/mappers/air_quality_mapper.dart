import 'package:samuelon/config/domain/entities/air_quality.dart';
import 'package:samuelon/config/infrastructure/models/openweather/air_quality_response.dart';

class AirQualityMapper {
  static AirQuality airQualityOW(
    AirPollutionResponse airQualityResponce,
  ) => AirQuality(aqi: airQualityResponce.aqi, components: airQualityResponce.components, dt: airQualityResponce.dt);
}

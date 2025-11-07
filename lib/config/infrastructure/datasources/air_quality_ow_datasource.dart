import 'package:dio/dio.dart';
import 'package:samuelon/config/constants/environment.dart';
import 'package:samuelon/config/domain/datasources/air_quality_datasource.dart';
import 'package:samuelon/config/domain/entities/air_quality.dart';
import 'package:samuelon/config/domain/entities/city.dart';
import 'package:samuelon/config/infrastructure/mappers/air_quality_mapper.dart';
import 'package:samuelon/config/infrastructure/models/openweather/air_quality_response.dart';

class AirQualityOwDatasource extends AirQualityDatasource {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'http://api.openweathermap.org/data/2.5',
        queryParameters: {'appid': Environment.openWeatherKey},
      ),
    );

  @override
  Future<AirQuality> getAirQualityByName(City city) async {
    final response = await dio.get('/air_pollution', queryParameters: {
      'lat' : city.lat,
      'lon' : city.lon,
    });

    final airQualityResponce = AirPollutionResponse.fromJson(response.data);

    final AirQuality airQuality = AirQualityMapper.airQualityOW(airQualityResponce);
    return airQuality;
  }
}

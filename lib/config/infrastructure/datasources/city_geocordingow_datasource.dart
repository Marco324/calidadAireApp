import 'package:geolocator/geolocator.dart';
import 'package:samuelon/config/constants/environment.dart';
import 'package:samuelon/config/domain/datasources/city_datasource.dart';

import 'package:dio/dio.dart';
import 'package:samuelon/config/domain/entities/city.dart';
import 'package:samuelon/config/infrastructure/mappers/city_mapper.dart';
import 'package:samuelon/config/infrastructure/models/openweather/geocoding_response.dart';

class CityGeocordingowDatasource extends CityDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'http://api.openweathermap.org/geo/1.0',
      queryParameters: {'appid': Environment.openWeatherKey},
    ),
  );

  @override
  Future<City> getCity(Position position) async {
    final response = await dio.get(
      '/reverse',
      queryParameters: {
        'lat': position.latitude,
        'lon': position.longitude,
        'limit': 1,
      },
    );

    final geoCodingResponse = GeoCodingResponse.fromJson(response.data[0]);

    final City city = CityMapper.geoCodingToEntity(geoCodingResponse);
    return city;
  }

  @override
  Future<List<City>> getSearchCities(String cityName) async {
    if (cityName == '') return [];

    final response = await dio.get(
      '/direct',
      queryParameters: {'q': cityName, 'limit': 5},
    );

    final List<dynamic> data = response.data;

    final List<GeoCodingResponse> geoCodingResponses = data
        .map((json) => GeoCodingResponse.fromJson(json))
        .toList();

    final List<City> cities = geoCodingResponses
        .map((geo) => CityMapper.geoCodingToEntity(geo))
        .toList();

    return cities;
  }
}

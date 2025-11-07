import 'package:samuelon/config/domain/entities/city.dart';
import 'package:samuelon/config/infrastructure/models/openweather/geocoding_response.dart';

class CityMapper {
  static City geoCodingToEntity(GeoCodingResponse geocodingResponse) => City(
      name: geocodingResponse.name,
      lat: geocodingResponse.lat,
      lon: geocodingResponse.lon,
      country: geocodingResponse.country,
      state: geocodingResponse.state,
    );
}

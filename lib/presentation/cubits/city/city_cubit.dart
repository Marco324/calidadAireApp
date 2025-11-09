import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:samuelon/config/domain/entities/city.dart';
import 'package:samuelon/config/domain/repositories/city_repository.dart';

part 'city_state.dart';

class CityCubit extends Cubit<CityState> {
  final CityRepository repository;
  CityCubit(this.repository) : super(const CityState());

  Future <City> getCity(Position position) async {
    final city = await repository.getCity(position);
    emit(CityState(city: city));

    return city;
  }

  void updateCityName(String value) async {
    emit(state.copyWith(cityName: value));
  }

  Future <List<City>> getCities(String cityName) async {
    final cities = await repository.getSearchCities(cityName);
    emit(state.copyWith(cities: cities));

    return cities;
  }
}

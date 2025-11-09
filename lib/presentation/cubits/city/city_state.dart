part of 'city_cubit.dart';

class CityState extends Equatable {
  final City? city;
  final List<City> cities;
  final String cityName;
  const CityState({this.city, this.cities = const [], this.cityName = ''});


  CityState copyWith({
    final City? city,
    final List<City>? cities,
    final String? cityName
  }) => CityState(
    city: city ?? this.city,
    cities: cities ?? this.cities,
    cityName: cityName ?? this.cityName
  );

  @override
  List<Object?> get props => [city, cities, cityName];
}

part of 'city_cubit.dart';

class CityState extends Equatable {
  final City? city;
  const CityState({this.city});

  @override
  List<Object?> get props => [city];
}


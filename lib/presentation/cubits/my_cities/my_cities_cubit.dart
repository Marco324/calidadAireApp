import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:samuelon/config/domain/entities/city.dart';
import 'package:samuelon/config/domain/repositories/my_cities_repository.dart';

part 'my_cities_state.dart';

class MyCitiesCubit extends Cubit<MyCitiesState> {
  final MyCitiesRepository repository;
  MyCitiesCubit(this.repository) : super(MyCitiesState());

  Future<void> saveCity(City city) async {
    final alreadyExists = state.myCities.any(
      (c) =>
          c.name == city.name &&
          c.country == city.country &&
          c.state == city.state,
    );

    if (alreadyExists) {
      print('La ciudad ${city.name} ya existe en la lista.');
      return;
    }
    final savedCity = await repository.saveCity(city);
    final updatedList = List<City>.from(state.myCities)..add(savedCity);
    emit(state.copyWith(myCities: updatedList));
  }

  Future<void> loadCities() async {
    final myCities = await repository.getMyCitiesList();
    emit(state.copyWith(myCities: myCities));
  }

  Future<void> deleteCity(int id) async {
    await repository.deleteCity(id);
  }
}

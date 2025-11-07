 import 'package:flutter_bloc/flutter_bloc.dart'; 
import 'package:equatable/equatable.dart';
import 'package:samuelon/config/domain/entities/air_quality.dart';
import 'package:samuelon/config/domain/entities/city.dart';
import 'package:samuelon/config/domain/repositories/air_quality_repository.dart';

part 'air_quality_state.dart';

class AirQualityCubit extends Cubit<AirQualityState> {
  final AirQualityRepository repository;
  AirQualityCubit(this.repository) : super(AirQualityState());

  Future <AirQuality> getAirQuality(City city) async {
    final airQuality = await repository.getAirQualityByName(city);
    emit(AirQualityState(airQuality: airQuality));

    return airQuality;
  }

}

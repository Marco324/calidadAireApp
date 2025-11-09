part of 'my_cities_cubit.dart';

class MyCitiesState extends Equatable {
  final List<City> myCities;
  const MyCitiesState({this.myCities = const []});

  MyCitiesState copyWith ({
    final List<City>? myCities
  }) => MyCitiesState(
    myCities: myCities ?? this.myCities
  );

  @override
  List<Object> get props => [myCities];
}


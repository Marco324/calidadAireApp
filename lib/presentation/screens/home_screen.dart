import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:samuelon/config/domain/entities/air_quality.dart';
import 'package:samuelon/config/helpers/aqi_colors.dart';
import 'package:samuelon/presentation/cubits/blocs.dart';

class HomeScreen extends StatefulWidget {
  static const name = 'home-screen';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<LocationCubit>().getCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: MultiBlocListener(
        listeners: [
          // Escucha cambios en LocationCubit
          BlocListener<LocationCubit, LocationState>(
            listener: (context, locationState) {
              if (locationState is LocationLoaded) {
                context.read<CityCubit>().getCity(locationState.position);
              }
            },
          ),
          // Escucha cambios en CityCubit
          BlocListener<CityCubit, CityState>(
            listener: (context, cityState) {
              if (cityState.city != null) {
                context.read<AirQualityCubit>().getAirQuality(cityState.city!);
              }
            },
          ),
        ],
        child: SafeArea(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 36),
            // alignment: Alignment.,
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Mostrar ciudad
                BlocBuilder<CityCubit, CityState>(
                  builder: (context, state) {
                    if (state.city != null) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            state.city!.name,
                            style: textTheme.headlineLarge,
                          ),
                          Text('LAT: ${state.city!.lat.toString()}'),
                          Text('LON: ${state.city!.lon.toString()}'),
                        ],
                      );
                    } else {
                      return const Text('Cargando ciudad...');
                    }
                  },
                ),
                const SizedBox(height: 40),

                //Ubicación Actual
                // Mostrar calidad del aire
                BlocBuilder<AirQualityCubit, AirQualityState>(
                  builder: (context, state) {
                    if (state.airQuality != null) {
                      final air = state.airQuality!;
                      return ActualLocationAQI(textTheme: textTheme, air: air);
                    } else {
                      return const Text('Cargando calidad del aire...');
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ActualLocationAQI extends StatelessWidget {
  const ActualLocationAQI({
    super.key,
    required this.textTheme,
    required this.air,
  });

  final TextTheme textTheme;
  final AirQuality air;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Ubicación Actual', style: textTheme.titleLarge),
        Card(
          
          color: AqiTransform.getAqiColor(air.aqi),
          child: InkWell(
            borderRadius: BorderRadius.circular(0),
            onTap: () {
              
            },
            child: SizedBox(
              height: 180,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Índice de Calidad del Aire (AQI): ${air.aqi}',
                  style: textTheme.titleLarge,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}

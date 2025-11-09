import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:samuelon/config/domain/entities/air_quality.dart';
import 'package:samuelon/config/domain/entities/city.dart';
import 'package:samuelon/config/helpers/aqi_transform.dart';
import 'package:samuelon/presentation/cubits/blocs.dart';
import 'package:samuelon/presentation/widgets/widgets.dart';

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
      body: SingleChildScrollView(
        child: MultiBlocListener(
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
                  context.read<AirQualityCubit>().getAirQuality(
                    cityState.city!,
                  );
                }
              },
            ),
          ],
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.center,
                colors: [
                  Color.fromARGB(255, 0, 0, 0),
                  Color.fromARGB(255, 29, 29, 29),
                ],
              ),
            ),
            child: SafeArea(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 36,
                ),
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
                                style: textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              // Text('LAT: ${state.city!.lat.toString()}'),
                              // Text('LON: ${state.city!.lon.toString()}'),
                            ],
                          );
                        } else {
                          return const Text('Cargando ciudad...');
                        }
                      },
                    ),

                    //Ubicación Actual

                    // Mostrar calidad del aire
                    BlocBuilder<AirQualityCubit, AirQualityState>(
                      builder: (context, state) {
                        if (state.airQuality != null) {
                          final air = state.airQuality!;
                          return Column(
                            children: [
                              const SizedBox(height: 28),
                              Container(
                                width: 200,
                                height: 200,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    20,
                                  ), // borde redondeado
                                  boxShadow: [
                                    BoxShadow(
                                      color: AqiTransform.getAqiColor(air.aqi).withValues(
                                        alpha: 0.8,
                                      ), 
                                      blurRadius: 36,
                                      offset: const Offset(0, 0),
                                    ),
                                  ],
                                ),
                                clipBehavior: Clip
                                    .hardEdge, 
                                child: Image.asset(
                                  AqiTransform.getAqiImages(air.aqi),
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(height: 40),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    'Ubicación Actual',
                                    style: textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textAlign: TextAlign.start,
                                  ),
                                ],
                              ),
                              ActualLocationAQI(
                                textTheme: textTheme,
                                air: air,
                                city: context.read<CityCubit>().state.city!,
                              ),
                            ],
                          );
                        } else {
                          return const Text('Cargando calidad del aire...');
                        }
                      },
                    ),

                    const SizedBox(height: 36),

                    //Mis Ciudades
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'Mis Ciudades',
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        MisCiudadesLista(),
                        ContainerWithShadowCard(
                          color: Colors.blueAccent,
                          functionTap: () {
                            context.push('/search');
                          },
                          content: Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.blueAccent,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 48,
                                  vertical: 22,
                                ),
                                child: Icon(Icons.add, size: 36),
                              ),
                              Spacer(),
                              Text(
                                'Agregar ciudad',
                                style: textTheme.headlineSmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MisCiudadesLista extends StatelessWidget {
  const MisCiudadesLista({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return BlocBuilder<MyCitiesCubit, MyCitiesState>(
      builder: (context, state) {
        final cities = state.myCities;

        if (cities.isEmpty) {
          return const SizedBox();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: cities.map((city) {
            return FutureBuilder(
              future: context.read<AirQualityCubit>().getAirQuality(city),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return ContainerWithShadowCard(
                    color: Colors.grey.shade800,
                    functionTap: () {},
                    content: Column(
                      children: [
                        Text(city.name),
                        const SizedBox(height: 8),
                        const Text('Cargando AQI...'),
                      ],
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return ContainerWithShadowCard(
                    color: Colors.red.shade400,
                    functionTap: () {},
                    content: Column(
                      children: [
                        Text(city.name),
                        const SizedBox(height: 8),
                        const Text('Error al cargar AQI'),
                      ],
                    ),
                  );
                }

                if (!snapshot.hasData) {
                  return ContainerWithShadowCard(
                    color: Colors.grey.shade700,
                    functionTap: () {},
                    content: Column(
                      children: [
                        Text(city.name),
                        const SizedBox(height: 8),
                        const Text('Sin datos'),
                      ],
                    ),
                  );
                }

                final air = snapshot.data!;
                return ContainerWithShadowCard(
                  color: AqiTransform.getAqiColor(air.aqi),
                  functionTap: () {
                    context.push('/city', extra: city);
                  },
                  content: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              city.name,
                              style: textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'País: ${city.country}',
                              style: textTheme.bodyMedium,
                            ),
                            Text(
                              'Estado: ${city.state}',
                              style: textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: AqiTransform.getAqiColor(air.aqi),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 48,
                          vertical: 18,
                        ),
                        child: Stack(
                          children: [
                            Text(
                              air.aqi.toString(),
                              style: textTheme.headlineLarge?.copyWith(
                                fontSize: 32,
                                foreground: Paint()
                                  ..style = PaintingStyle.stroke
                                  ..strokeWidth = 4
                                  ..color = Colors.black,
                              ),
                            ),
                            Text(
                              air.aqi.toString(),
                              style: textTheme.headlineLarge?.copyWith(
                                fontSize: 32,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }).toList(),
        );
      },
    );
  }
}

class ActualLocationAQI extends StatelessWidget {
  const ActualLocationAQI({
    super.key,
    required this.textTheme,
    required this.air,
    required this.city,
  });

  final TextTheme textTheme;
  final City city;
  final AirQuality air;

  @override
  Widget build(BuildContext context) {
    return ContainerWithShadowCard(
      color: AqiTransform.getAqiColor(air.aqi),
      functionTap: () {
        context.push('/city', extra: city);
      },
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // SizedBox(height: 24,),
          Container(
            decoration: BoxDecoration(
              color: AqiTransform.getAqiColor(air.aqi),
              borderRadius: BorderRadius.circular(16),
            ),
            padding: EdgeInsets.symmetric(horizontal: 48, vertical: 18),
            child: Stack(
              children: [
                Text(
                  air.aqi.toString(),
                  style: textTheme.headlineLarge?.copyWith(
                    fontSize: 32,
                    foreground: Paint()
                      ..style = PaintingStyle.stroke
                      ..strokeWidth = 4
                      ..color = Colors.black,
                  ),
                ),
                Text(
                  air.aqi.toString(),
                  style: textTheme.headlineLarge?.copyWith(
                    fontSize: 32,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Spacer(),
          Text('Índice de Calidad del Aire (AQI):', style: textTheme.bodyLarge),
          Text(
            AqiTransform.getAqiText(air.aqi),
            style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

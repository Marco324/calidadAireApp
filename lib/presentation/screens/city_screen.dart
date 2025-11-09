import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:samuelon/config/domain/entities/air_quality.dart';
import 'package:samuelon/config/domain/entities/city.dart';
import 'package:samuelon/config/helpers/aqi_transform.dart';
import 'package:samuelon/presentation/cubits/airQuality/air_quality_cubit.dart';
import 'package:samuelon/presentation/cubits/my_cities/my_cities_cubit.dart';
import 'package:samuelon/presentation/widgets/widgets.dart';

class CityScreen extends StatefulWidget {
  static String name = 'city';

  final City city;
  const CityScreen(this.city, {super.key});

  @override
  State<CityScreen> createState() => _CityScreenState();
}

class _CityScreenState extends State<CityScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AirQualityCubit>().getAirQuality(widget.city);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.city.name),
        actions: [
          widget.city.id != null
              ? IconButton(
                  onPressed: () async {
                    // Eliminar ciudad usando el Cubit
                    await context.read<MyCitiesCubit>().deleteCity(
                      widget.city.id!,
                    );

                    // Esperar un poco y volver atrás
                    await Future.delayed(const Duration(milliseconds: 300));
                    if (!context.mounted) return;
                    await context.read<MyCitiesCubit>().loadCities();
                    context.pop();
                  },
                  icon: Icon(Icons.star, color: Colors.yellow, size: 32),
                )
              : SizedBox(),
        ],
      ),
      body: BlocBuilder<AirQualityCubit, AirQualityState>(
        builder: (context, state) {
          if (state.airQuality == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final air = state.airQuality!;
          return SingleChildScrollView(child: CityAirQualityContent(air: air));
        },
      ),
    );
  }
}

class CityAirQualityContent extends StatelessWidget {
  const CityAirQualityContent({super.key, required this.air});

  final AirQuality air;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 32),
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AqiTransform.getAqiColor(air.aqi),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AqiTransform.getAqiColor(
                      air.aqi,
                    ).withValues(alpha: 0.5),
                    blurRadius: 24,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              padding: EdgeInsetsGeometry.zero,
              child: Center(
                child: Stack(
                  children: [
                    Text(
                      air.aqi.toString(),
                      style: textTheme.headlineLarge?.copyWith(
                        fontSize: 56,
                        foreground: Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth = 6
                          ..color = Colors.black,
                      ),
                    ),
                    Text(
                      air.aqi.toString(),
                      style: textTheme.headlineLarge?.copyWith(
                        fontSize: 56,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 48),

            ShadowContainer(
              color: AqiTransform.getAqiColor(air.aqi),
              child: Text(
                'Índice de Calidad del Aire (AQI): ${AqiTransform.getAqiText(air.aqi)}',
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 48),
            ShadowContainer(
              color: AqiTransform.getAqiColor(air.aqi),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Información Detallada', style: textTheme.titleLarge),
                  Text('Componentes:', style: textTheme.titleMedium),
                  ...air.components.entries.map(
                    (e) => Text('${e.key.toUpperCase()}: ${e.value} µg/m³'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),

            ShadowContainer(
              color: AqiTransform.getAqiColor(air.aqi),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Descripción', style: textTheme.titleLarge),
                  Text(AqiTransform.getAqiDescription(air.aqi)),
                ],
              ),
            ),

            const SizedBox(height: 48),

            ShadowContainer(
              color: AqiTransform.getAqiColor(air.aqi),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Recomendaciones', style: textTheme.titleLarge),
                  AqiTransform.getAqiRecomendations(air.aqi),
                ],
              ),
            ),

            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:go_router/go_router.dart';
import 'package:samuelon/config/infrastructure/datasources/air_quality_ow_datasource.dart';
import 'package:samuelon/config/infrastructure/datasources/city_geocordingow_datasource.dart';
import 'package:samuelon/config/infrastructure/datasources/drift_datasource.dart';
import 'package:samuelon/config/infrastructure/repositories/air_quality_repository_impl.dart';
import 'package:samuelon/config/infrastructure/repositories/city_repository_impl.dart';
import 'package:samuelon/config/infrastructure/repositories/my_cities_repository_impl.dart';
import 'package:samuelon/config/router/app_router.dart';
import 'package:samuelon/config/theme/app_theme.dart';
import 'package:samuelon/presentation/cubits/blocs.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  final prefs = await SharedPreferences.getInstance();
  final isFirstTime = prefs.getBool('isFirstTime') ?? true;

  final router = createAppRouter(isFirstTime);

  final datasource = DriftDatasource();
  final myCitiesRepository = MyCitiesRepositoryImpl(datasource);

  final datasourceCity = CityGeocordingowDatasource();
  final repositoryCity = CityRepositoryImpl(datasourceCity);

  final datasourceAirQuality = AirQualityOwDatasource();
  final repositoryQuality = AirQualityRepositoryImpl(datasourceAirQuality);


  runApp(MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (context) => LocationCubit(),
      ),
      BlocProvider(
        create: (context) => CityCubit(repositoryCity),
      ),
      BlocProvider(
        create: (context) => AirQualityCubit(repositoryQuality),
      ),
      BlocProvider(
        create: (context) => MyCitiesCubit(myCitiesRepository)..loadCities(),
      ),
    ],
    child: MainApp(router: router),
  ));
}

class MainApp extends StatelessWidget {
  final GoRouter router;
  const MainApp({super.key, required this.router});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      theme: AppTheme().getTheme(),
    );
  }
}

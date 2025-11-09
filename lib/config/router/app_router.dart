import 'package:go_router/go_router.dart';
import 'package:samuelon/config/domain/entities/city.dart';
import 'package:samuelon/presentation/screens/screens.dart';

GoRouter createAppRouter(bool isFirstTime) {
  return GoRouter(
    initialLocation: isFirstTime ? '/welcome' : '/',
    routes: [
      GoRoute(
        path: '/',
        name: HomeScreen.name,
        builder: (context, state) => HomeScreen(),
      ),
      GoRoute(
        path: '/welcome',
        name: WelcomeScreen.name,
        builder: (context, state) => WelcomeScreen(),
      ),
      GoRoute(
        path: '/search',
        name: SearchScreen.name,
        builder: (context, state) {
          return SearchScreen();
        },
      ),
      GoRoute(
        path: '/city',
        name: CityScreen.name,
        builder: (context, state) {
          final city = state.extra as City;
          return CityScreen(city);
        },
      ),
      GoRoute(
        path: '/location-permission',
        name: LocationPermissionScreen.name,
        builder: (context, state) => LocationPermissionScreen(),
      ),
    ],
  );
}

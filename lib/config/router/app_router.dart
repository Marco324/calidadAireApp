import 'package:go_router/go_router.dart';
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
        path: '/location-permission',
        name: LocationPermissionScreen.name,
        builder: (context, state) => LocationPermissionScreen(),
      ),
    ],
  );
}
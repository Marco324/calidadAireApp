import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocationPermissionScreen extends StatelessWidget {
  static const name = 'location-permission';
  const LocationPermissionScreen({super.key});

  Future<void> _requestPermission(BuildContext context) async {
    final permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isFirstTime', false);
      if(!context.mounted) return;
      context.go('/');
    } else {
      if(!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Se necesita activar la ubicación para continuar.'),
        ),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 48),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image(image: AssetImage('assets/locationImage.png')),
                SizedBox(height: 24),
                Text('Obtén la calidad del aire en \ntu zona', style: textTheme.headlineSmall, textAlign: TextAlign.center,),
                SizedBox(height: 36),
                Text(
                  'Para brindarte información precisa sobre la calidad del aire y el clima en tu entorno, necesitamos acceder a la ubicación en tu dispositivo.\n Activa la ubicación para conocer los niveles de contaminación y recomendaciones ambientales cerca de ti.',
                  style: textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                Spacer(),
                FilledButton(onPressed: () => _requestPermission(context), child: Text('Localizar mi ciudad')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

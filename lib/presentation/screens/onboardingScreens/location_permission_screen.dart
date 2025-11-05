import 'package:flutter/material.dart';

class LocationPermissionScreen extends StatelessWidget {
  static const name = 'location-permission';
  const LocationPermissionScreen({super.key});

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
                Text('Obtén la calidad del aire en \ntu zona', style: textTheme.headlineSmall, textAlign: TextAlign.center,),
                SizedBox(height: 36),
                Text(
                  'Para brindarte información precisa sobre la calidad del aire y el clima en tu entorno, necesitamos acceder a la ubicación en tu dispositivo.\n Activa la ubicación para conocer los niveles de contaminación y recomendaciones ambientales cerca de ti.',
                  style: textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                Spacer(),
                FilledButton(onPressed: () {}, child: Text('Localizar mi ciudad')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

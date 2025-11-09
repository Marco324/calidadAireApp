import 'package:flutter/material.dart';

class AqiTransform {
  static const Map<int, Color> aqiToColor = {
    1: Color(0xFF00E400),
    2: Color.fromARGB(255, 255, 255, 0),
    3: Color(0xFFFF7E00),
    4: Color(0xFFFF0000),
    5: Color(0xFF8F3F97),
  };

  static const Map<int, String> aqiToText = {
    1: 'Buena',
    2: 'Justo',
    3: 'Moderada',
    4: 'Pobre',
    5: 'Muy Pobre',
  };

  static const Map<int, String> aqiToImage = {
    1: 'assets/level1.png',
    2: 'assets/level2.png',
    3: 'assets/level3.png',
    4: 'assets/level4.png',
    5: 'assets/level5.png',
  };

  static const Map<int, String> aqiToDescription = {
    1: 'La calidad del aire es óptima. Los niveles de gases y partículas finas son muy bajos.',
    2: 'La calidad del aire es buena, con presencia ligera de contaminantes como PM2.5 o NO₂, pero dentro de límites seguros.',
    3: 'Contaminantes como PM2.5, O₃ o NO₂ alcanzan niveles donde pueden generar molestias en personas vulnerables.',
    4: 'La calidad del aire es mala. Los niveles de partículas finas (PM2.5 y PM10) suelen estar altos; también pueden presentarse concentraciones fuertes de NO₂, SO₂ u O₃.',
    5: 'Altas concentraciones de partículas y gases: PM2.5, PM10, NO₂, SO₂, CO, O₃ y NH₃. Nivel peligroso para la salud.',
  };

  static const Map<int, Widget> aqiToRecomendations = {
    1: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Actividades al aire libre totalmente seguras.'),
        SizedBox(height: 4),
        Text('Ventilar la casa sin problema.'),
        SizedBox(height: 4),
        Text('Ideal para hacer ejercicio intenso afuera.'),
        SizedBox(height: 4),
        Text(
          'No se requieren precauciones especiales, incluso para personas sensibles.',
        ),
      ],
    ),
    2: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Actividades al aire libre recomendadas.'),
        SizedBox(height: 4),
        Text(
          'Las personas muy sensibles (asma, alergias severas) pueden presentar molestias leves.',
        ),
        SizedBox(height: 4),
        Text(
          'Si hay nivel moderado de PM2.5, evitar ejercicio intenso muy prolongado.',
        ),
        SizedBox(height: 4),
        Text(
          'Mantener ventanas abiertas, pero cerrar si se detecta olor o irritación.',
        ),
      ],
    ),
    3: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Se puede estar al aire libre, pero evitar ejercicio físico intenso.',
        ),
        SizedBox(height: 4),
        Text('Personas sensibles deben reducir la exposición prolongada.'),
        SizedBox(height: 4),
        Text('Si hay ozono (O₃) alto, evitar salir entre 12:00–17:00.'),
        SizedBox(height: 4),
        Text('Mantener interiores ventilados con moderación.'),
        SizedBox(height: 4),
        Text('Considerar cubrebocas si hay aumento en PM2.5 o PM10.'),
      ],
    ),
    4: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Evitar actividades al aire libre.'),
        SizedBox(height: 4),
        Text('Personas sensibles: permanecer en interiores.'),
        SizedBox(height: 4),
        Text('Mantener puertas y ventanas cerradas.'),
        SizedBox(height: 4),
        Text('Usar purificador de aire si se cuenta con uno.'),
        SizedBox(height: 4),
        Text(
          'En exteriores, usar cubrebocas tipo KN95 (reduce exposición a PM2.5).',
        ),
        SizedBox(height: 4),
        Text(
          'Si hay SO₂ o CO altos, evitar por completo exteriores y encender ventilación interna.',
        ),
      ],
    ),
    5: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Permanecer en interiores tanto como sea posible.'),
        SizedBox(height: 4),
        Text('Evitar ejercicio físico en el exterior.'),
        SizedBox(height: 4),
        Text('Sellar ventanas y puertas; usar purificador si está disponible.'),
        SizedBox(height: 4),
        Text('Usar mascarilla KN95 o N95 si se debe salir.'),
        SizedBox(height: 4),
        Text(
          'Personas sensibles deben buscar refugio interior y evitar totalmente la exposición.',
        ),
        SizedBox(height: 4),
        Text(
          'Si hay fuerte presencia de CO, revisar ventilación en interiores (CO puede filtrarse de fuentes locales).',
        ),
      ],
    ),
  };

  static Color getAqiColor(int? aqi) {
    return aqiToColor[aqi] ?? Colors.grey;
  }

  static String getAqiText(int? aqi) {
    return aqiToText[aqi] ?? 'Desconocida';
  }

  static String getAqiDescription(int? aqi) {
    return aqiToDescription[aqi] ?? '';
  }

  static Widget getAqiRecomendations(int? aqi) {
    return aqiToRecomendations[aqi] ?? Text('No-Recomendaciones');
  }

  static String getAqiImages(int? aqi) {
    return aqiToImage[aqi] ?? 'assets/level1.png';
  }
}

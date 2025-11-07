import 'package:flutter/material.dart';

class AqiTransform {
  static const Map<int, Color> aqiToColor = {
    1:  Color(0xFF00E400),
    2:  Color(0xFFFFFF00),
    3:  Color(0xFFFF7E00),
    4:  Color(0xFFFF0000),
    5:  Color(0xFF8F3F97),
  };


  
  static Color getAqiColor(int? aqi) {
    return aqiToColor[aqi] ?? Colors.grey;
  }

  
}

import 'dart:math';

import 'package:flutter/material.dart';

abstract class Palette {
  static const Color primary = Color(0xff165102);
  static const Color scaffoldBackgroundColor = Color(0xffFFFFFF);
  static const Color labeltextcolor = Color(0x73000000);
  static const Color discription_text = Color(0x732B2B2B);
}

MaterialColor generateMaterialColor(Color color) {
  return MaterialColor(color.toARGB32(), {
    50: tintColor(color, 0.9),
    100: tintColor(color, 0.8),
    200: tintColor(color, 0.6),
    300: tintColor(color, 0.4),
    400: tintColor(color, 0.2),
    500: color,
    600: shadeColor(color, 0.1),
    700: shadeColor(color, 0.2),
    800: shadeColor(color, 0.3),
    900: shadeColor(color, 0.4),
  });
}

int tintValue(int value, double factor) {
  return max(0, min((value + ((255 - value) * factor)).round(), 255));
}

Color tintColor(Color color, double factor) {
  return Color.fromARGB(
    255,
    tintValue((color.r * 255.0).round().clamp(0, 255), factor),
    tintValue((color.g * 255.0).round().clamp(0, 255), factor),
    tintValue((color.b * 255.0).round().clamp(0, 255), factor),
  );
}

int shadeValue(int value, double factor) {
  return max(0, min(value - (value * factor).round(), 255));
}

Color shadeColor(Color color, double factor) {
  return Color.fromARGB(
    255,
    shadeValue((color.r * 255.0).round().clamp(0, 255), factor),
    shadeValue((color.g * 255.0).round().clamp(0, 255), factor),
    shadeValue((color.b * 255.0).round().clamp(0, 255), factor),
  );
}

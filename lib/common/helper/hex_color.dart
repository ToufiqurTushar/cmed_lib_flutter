import 'package:flutter/material.dart';

class HexColor extends Color {
  // Constructor for HexColor with null safety
  HexColor(final String hex) : super(_getColorFromHex(hex));

  // Helper function to convert hex string to int with null safety
  static int _getColorFromHex(String hexColor) {
    hexColor = hexColor.replaceAll('#', '');
    if (hexColor.length == 6) {
      hexColor = 'FF' + hexColor; // Add FF if no opacity is provided
    }
    return int.parse(hexColor, radix: 16); // Parse the hex string to an integer
  }
}

extension HexColorExtension on String {
  Color toColor({Color fallback = Colors.transparent}) {
    String hex = replaceAll('#', '').trim();

    // Expand 3-digit shorthand (e.g., "F0A" -> "FF00AA")
    if (hex.length == 3) {
      hex = hex.split('').map((c) => '$c$c').join();
    }

    // Add full opacity alpha if 6-digit RGB
    if (hex.length == 6) {
      hex = 'FF$hex';
    }

    // Ensure valid 8-digit ARGB length
    if (hex.length != 8) return fallback;

    final int? parsed = int.tryParse(hex, radix: 16);
    return parsed != null ? Color(parsed) : fallback;
  }
}
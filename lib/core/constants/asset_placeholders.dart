import 'package:flutter/material.dart';

class AssetPlaceholders {
  // Focus Pets (Mock Icons until we have images)
  static const Map<String, IconData> petIcons = {
    'default_pet': Icons.pets,
    'cat': Icons.catching_pokemon,
    'dog': Icons.cruelty_free,
    'bird': Icons.flutter_dash,
    'robot': Icons.smart_toy,
  };

  // Themes (Colors)
  static const Map<String, Color> themeColors = {
    'default_red': Color(0xFFFF6B6B),
    'ocean_blue': Color(0xFF4ECDC4),
    'forest_green': Color(0xFF2ECC71),
    'sunset_orange': Color(0xFFFF9F43),
    'purple_haze': Color(0xFF9B59B6),
    'night_mode': Color(0xFF34495E),
  };

  // Sounds (Mock Paths)
  static const Map<String, String> sounds = {
    'none': '',
    'rain': 'sounds/rain.mp3',
    'cafe': 'sounds/cafe.mp3',
    'white_noise': 'sounds/white_noise.mp3',
    'lofi': 'sounds/lofi.mp3',
  };
}

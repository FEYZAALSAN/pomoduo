import 'package:flutter/material.dart';

enum SoundCategory {
  mode,
  nature,
  ambience,
}

class Sound {
  final String id;
  final String name;
  final String assetPath;
  final IconData icon;
  final SoundCategory category;

  const Sound({
    required this.id,
    required this.name,
    required this.assetPath,
    required this.icon,
    required this.category,
  });
}

import 'package:flutter/material.dart';
import '../../domain/models/sound.dart';

class SoundRepository {
  List<Sound> getSounds() {
    return [
      // Modes
      const Sound(
        id: 'silent',
        name: 'Sessiz Mod',
        assetPath: 'silent',
        icon: Icons.power_settings_new, // Or Icons.volume_off, but volume_off is used for mute. power_settings_new implies "off/standby". Let's use notifications_off or similar. Let's stick to user request "silent mode".
        // Icons.do_not_disturb_on is also good.
        category: SoundCategory.mode,
      ),

      // Nature Sounds
      const Sound(
        id: 'forest',
        name: 'Orman',
        assetPath: 'sounds/forest.mp3',
        icon: Icons.forest,
        category: SoundCategory.nature,
      ),
      const Sound(
        id: 'rain',
        name: 'Yağmur',
        assetPath: 'sounds/rain.mp3',
        icon: Icons.water_drop,
        category: SoundCategory.nature,
      ),
      const Sound(
        id: 'sea',
        name: 'Deniz',
        assetPath: 'sounds/sea.mp3',
        icon: Icons.waves,
        category: SoundCategory.nature,
      ),
      const Sound(
        id: 'fire',
        name: 'Ateş',
        assetPath: 'sounds/fire.mp3',
        icon: Icons.local_fire_department,
        category: SoundCategory.nature,
      ),
      
      // Ambience Sounds
      const Sound(
        id: 'cafe',
        name: 'Kafe',
        assetPath: 'sounds/cafe.mp3',
        icon: Icons.coffee,
        category: SoundCategory.ambience,
      ),
      const Sound(
        id: 'office',
        name: 'Ofis',
        assetPath: 'sounds/office.mp3',
        icon: Icons.computer,
        category: SoundCategory.ambience,
      ),
    ];
  }
}

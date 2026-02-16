import 'package:flutter/foundation.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioService extends ChangeNotifier {
  final AudioPlayer _player = AudioPlayer();
  String? _currentSound;
  bool _isPlaying = false;
  double _volume = 0.5;

  String? get currentSound => _currentSound;
  bool get isPlaying => _isPlaying;
  double get volume => _volume;

  AudioService() {
    // Başlangıç ses seviyesi
    _player.setVolume(_volume);
    
    // Player durumunu dinle (opsiyonel, ama iyi olur)
    _player.onPlayerStateChanged.listen((state) {
      final newIsPlaying = state == PlayerState.playing;
      if (_isPlaying != newIsPlaying) {
        _isPlaying = newIsPlaying;
        notifyListeners();
      }
    });
  }

  Future<void> setVolume(double volume) async {
    _volume = volume;
    await _player.setVolume(volume);
    notifyListeners();
  }

  Future<void> playSound(String assetPath) async {
     // Eğer aynı ses ve zaten çalıyorsa, durdur (toggle davranışı istersek)
     // Veya kullanıcı arayüzünde "seçili olanı tekrar seçince ne olsun" kararı.
     // Mevcut kodda: aynı ses ise devam et diyordu.
     // Fakat sorun "iki kere basmam gerekiyor" idi. Muhtemelen UI senkronize değildi.
     
    if (_currentSound == assetPath && _isPlaying) {
       // Zaten çalıyor. Kullanıcı durdurmak istiyorsa butona basmalı veya başka ses seçmeli.
       // Ama belki de kullanıcı "yeniden başlat" gibi hissediyor.
       // Şimdilik aynen bırakalım, UI düzelince tek tık yetecek.
      return;
    }

    // Stop previous sound
    await _player.stop();

    if (assetPath.isEmpty || assetPath == 'none') {
      _currentSound = null;
      _isPlaying = false;
      notifyListeners();
      return;
    }

    // Silent mode handling
    if (assetPath == 'silent') {
      _currentSound = assetPath;
      _isPlaying = false; // It's "playing" silence, effectively stopped but selected.
      // But if we say isPlaying = false, the UI might show "play" icon if we had one.
      // Here we don't have play/pause button, just selection.
      // So isPlaying=false is correct for the player state.
      notifyListeners();
      return;
    }

    try {
      // Play new sound (looping)
      await _player.setReleaseMode(ReleaseMode.loop);
      await _player.setVolume(_volume);
      await _player.play(AssetSource(assetPath));
      _currentSound = assetPath;
      _isPlaying = true;
      notifyListeners();
    } catch (e) {
      debugPrint('Error playing sound: $e');
      _isPlaying = false;
      _currentSound = null;
      notifyListeners();
    }
  }

  Future<void> stop() async {
    await _player.stop();
    _isPlaying = false;
    _currentSound = null;
    notifyListeners();
  }
  
  // Toggle mute helper
  void toggleMute() {
    if (_volume > 0) {
      // Mute
      setVolume(0);
    } else {
      // Unmute (restore to default or last known? For simplicity 0.5)
      setVolume(0.5);
    }
  }
}

final audioServiceProvider = ChangeNotifierProvider<AudioService>((ref) {
  return AudioService();
});

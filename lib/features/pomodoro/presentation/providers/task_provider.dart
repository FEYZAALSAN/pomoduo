import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'task_provider.g.dart';

/// Mevcut görev metnini tutan provider
@riverpod
class CurrentTask extends _$CurrentTask {
  @override
  String build() {
    return ''; // Başlangıçta boş
  }

  /// Görev metnini güncelle
  void setTask(String task) {
    state = task;
  }

  /// Görevi temizle
  void clearTask() {
    state = '';
  }
}

/// Hazır görev etiketleri
final List<String> taskTags = [
  'Kitap',
  'Spor',
  'Kodlama',
  'Ders',
  'İş',
];








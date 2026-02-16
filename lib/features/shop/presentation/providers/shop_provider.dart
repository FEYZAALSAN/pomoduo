import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/shop_item.dart';
import '../../../gamification/presentation/providers/currency_provider.dart';
import '../../../../core/constants/asset_placeholders.dart';

part 'shop_provider.g.dart';

@riverpod
class ShopNotifier extends _$ShopNotifier {
  late Box<ShopItem> _box;

  @override
  List<ShopItem> build() {
    _initBox();
    return [];
  }

  Future<void> _initBox() async {
    _box = await Hive.openBox<ShopItem>('shop_items');
    
    // Seed initial items if empty
    if (_box.isEmpty) {
      await _seedItems();
    }
    
    state = _box.values.toList();
  }

  Future<void> _seedItems() async {
    final items = [
      // Themes
      ShopItem(
        id: 'theme_ocean',
        name: 'Okyanus Mavisi',
        description: 'Ferahlatıcı bir okyanus teması.',
        type: 'theme',
        cost: 150,
        assetPath: 'ocean_blue',
      ),
      ShopItem(
        id: 'theme_forest',
        name: 'Orman Yeşili',
        description: 'Doğa ile iç içe hisset.',
        type: 'theme',
        cost: 150,
        assetPath: 'forest_green',
      ),
      ShopItem(
        id: 'theme_sunset',
        name: 'Gün Batımı',
        description: 'Sıcak ve enerjik renkler.',
        type: 'theme',
        cost: 200,
        assetPath: 'sunset_orange',
      ),

      // Focus Pets
      ShopItem(
        id: 'pet_cat',
        name: 'Kedi',
        description: 'Sevimli bir kedi dost.',
        type: 'pet',
        cost: 300,
        assetPath: 'cat',
      ),
      ShopItem(
        id: 'pet_dog',
        name: 'Köpek',
        description: 'Sadık bir çalışma arkadaşı.',
        type: 'pet',
        cost: 300,
        assetPath: 'dog',
      ),
      ShopItem(
        id: 'pet_robot',
        name: 'Robot',
        description: 'Gelecekten gelen dost.',
        type: 'pet',
        cost: 500,
        assetPath: 'robot',
      ),

      // Sounds
      ShopItem(
        id: 'sound_rain',
        name: 'Yağmur Sesi',
        description: 'Huzurlu yağmur sesi.',
        type: 'sound',
        cost: 100,
        assetPath: 'rain',
      ),
      ShopItem(
        id: 'sound_cafe',
        name: 'Kafe Ortamı',
        description: 'Üretken kafe gürültüsü.',
        type: 'sound',
        cost: 100,
        assetPath: 'cafe',
      ),
    ];

    for (var item in items) {
      await _box.put(item.id, item);
    }
  }

  Future<bool> buyItem(String itemId) async {
    final item = _box.get(itemId);
    if (item == null || item.isUnlocked) return false;

    final currentBalance = ref.read(currencyProvider);
    
    if (currentBalance >= item.cost) {
      // Deduct coins
      await ref.read(currencyProvider.notifier).spend(item.cost);
      
      // Unlock item
      item.isUnlocked = true;
      await item.save();
      
      // Refresh state
      state = _box.values.toList();
      return true;
    } else {
      return false; // Not enough coins
    }
  }
}

import 'package:hive/hive.dart';

part 'shop_item.g.dart';

@HiveType(typeId: 5)
class ShopItem extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String type; // 'theme', 'pet', 'sound'

  @HiveField(4)
  final int cost;

  @HiveField(5)
  bool isUnlocked;

  @HiveField(6)
  final String assetPath;

  ShopItem({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.cost,
    this.isUnlocked = false,
    required this.assetPath,
  });
}

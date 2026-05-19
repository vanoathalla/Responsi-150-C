import 'package:hive/hive.dart';

part 'cart_model.g.dart';

@HiveType(typeId: 0)
class CartModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String backgroundImage;

  @HiveField(3)
  final double rating;

  @HiveField(4)
  int qty;

  @HiveField(5)
  final String username;

  @HiveField(6)
  final String released;

  CartModel({
    required this.id,
    required this.name,
    required this.backgroundImage,
    required this.rating,
    required this.qty,
    required this.username,
    required this.released,
  });
}

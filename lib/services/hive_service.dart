import 'package:hive_flutter/hive_flutter.dart';
import '../models/cart_model.dart';

class HiveService {
  static Box<CartModel> get _cartBox => Hive.box<CartModel>('cartBox');

  static Future<void> addToCart(CartModel item) async {
    await _cartBox.add(item);
  }

  static List<CartModel> getCartByUsername(String username) {
    return _cartBox.values.where((item) => item.username == username).toList();
  }

  static Future<void> updateQty(CartModel item, int newQty) async {
    item.qty = newQty;
    await item.save();
  }

  static Future<void> deleteCartItem(CartModel item) async {
    await item.delete();
  }
}

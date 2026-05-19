import 'package:get/get.dart';
import '../../models/cart_model.dart';
import '../../services/hive_service.dart';
import '../../services/auth_service.dart';

class CartController extends GetxController {
  var cartItems = <CartModel>[].obs;

  int get totalQty => cartItems.fold(0, (sum, item) => sum + item.qty);

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  void loadCart() async {
    String currentUser = await AuthService.getUsername() ?? '';
    cartItems.value = HiveService.getCartByUsername(currentUser);
  }

  void increaseQty(int index) async {
    final item = cartItems[index];
    await HiveService.updateQty(item, item.qty + 1);
    loadCart();
  }

  void decreaseQty(int index) async {
    final item = cartItems[index];
    if (item.qty > 1) {
      await HiveService.updateQty(item, item.qty - 1);
      loadCart();
    }
  }

  void deleteItem(int index) async {
    final item = cartItems[index];
    await HiveService.deleteCartItem(item);
    loadCart();
  }
}

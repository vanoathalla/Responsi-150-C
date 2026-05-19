import 'package:get/get.dart';
import '../../models/product_model.dart';
import '../../models/cart_model.dart';
import '../../services/hive_service.dart';
import '../../services/auth_service.dart';
import '../../routes/app_routes.dart';

class DetailController extends GetxController {
  late ProductModel game;
  var qty = 1.obs;

  @override
  void onInit() {
    super.onInit();
    game = Get.arguments as ProductModel;
  }

  void increment() {
    qty.value++;
  }

  void decrement() {
    if (qty.value > 1) {
      qty.value--;
    }
  }

  void addToCart() async {
    String currentUser = await AuthService.getUsername() ?? '';

    final cartItem = CartModel(
      id: game.id,
      name: game.name,
      backgroundImage: game.backgroundImage,
      rating: game.rating,
      qty: qty.value,
      username: currentUser,
      released: game.released,
    );

    await HiveService.addToCart(cartItem);

    Get.snackbar('Sukses', '${game.name} berhasil ditambahkan ke keranjang!');

    Get.offAllNamed(Routes.main);
  }
}

import 'package:get/get.dart';
import 'package:test/features/details/controller/details_controller.dart';
import 'package:test/features/cart/controller/cart_controller.dart';
import 'package:test/features/favorite/controller/favorite_controller.dart';

class DetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DetailsController());
    Get.lazyPut(() => CartController());
    Get.lazyPut(() => FavoriteController());
  }
}

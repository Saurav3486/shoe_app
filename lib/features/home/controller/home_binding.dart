import 'package:get/get.dart';
import 'package:test/features/home/controller/home_controller.dart';
import 'package:test/features/cart/controller/cart_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => CartController());
  }
}

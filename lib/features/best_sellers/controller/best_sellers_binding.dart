import 'package:get/get.dart';
import 'package:test/features/best_sellers/controller/best_sellers_controller.dart';

class BestSellersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BestSellersController());
  }
}

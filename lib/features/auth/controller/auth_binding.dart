import 'package:get/get.dart';
import 'package:test/core/network/dio_client.dart';
import 'package:test/features/auth/controller/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DioClient>(() => DioClient());
    Get.lazyPut<AuthController>(
      () => AuthController(dioClient: Get.find<DioClient>()),
    );
  }
}

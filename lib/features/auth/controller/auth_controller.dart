import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:test/core/constants/api_endpoints.dart';
import 'package:test/core/network/dio_client.dart';
import 'package:test/core/services/logger_service.dart';

class AuthController extends GetxController {
  final DioClient _dioClient;

  // Constructor with optional injection
  AuthController({DioClient? dioClient})
    : _dioClient = dioClient ?? DioClient();

  final RxBool isLoading = false.obs;

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    LoggerService.i("Attempting login for user: $email");

    try {
      final response = await _dioClient.post(
        ApiEndpoints.login,
        data: {'email': email, 'password': password},
      );

      LoggerService.i("Login successful: ${response.statusCode}");
      // Handle success logic here (e.g., save token)
    } catch (e) {
      LoggerService.e("Login failed", e);
      // Handle error logic here
    } finally {
      isLoading.value = false;
    }
  }
}

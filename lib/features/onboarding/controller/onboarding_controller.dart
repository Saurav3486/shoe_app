import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test/routes/name_routes.dart';

class OnboardingController extends GetxController {
  var currentIndex = 0.obs;
  final PageController pageController = PageController();

  void setCurrentIndex(int index) {
    currentIndex.value = index;
  }

  void next() {
    if (currentIndex.value < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      Get.offNamed(NameRoutes.signIn);
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}

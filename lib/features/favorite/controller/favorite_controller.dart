import 'package:get/get.dart';
import 'package:test/data/models/shoe_model.dart';

class FavoriteController extends GetxController {
  var favoriteItems = <ShoeModel>[].obs;

  bool isFavorite(ShoeModel shoe) {
    return favoriteItems.any((element) => element.id == shoe.id);
  }

  void toggleFavorite(ShoeModel shoe) {
    if (isFavorite(shoe)) {
      favoriteItems.removeWhere((element) => element.id == shoe.id);
      Get.snackbar(
        "Removed from Favourites",
        "${shoe.name} removed from favourites",
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 1),
      );
    } else {
      favoriteItems.add(shoe);
      Get.snackbar(
        "Added to Favourites",
        "${shoe.name} added to favourites",
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 1),
      );
    }
  }
}

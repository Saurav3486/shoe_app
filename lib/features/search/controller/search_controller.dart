import 'package:get/get.dart';
import 'package:test/data/models/shoe_model.dart';
import 'package:test/features/home/data/shoe_data.dart';

class SearchController extends GetxController {
  final RxList<ShoeModel> allShoes = <ShoeModel>[].obs;
  final RxList<ShoeModel> searchResults = <ShoeModel>[].obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize with all shoes
    allShoes.value = ShoeData.shoes;
    // Initially show all shoes (or empty if desired, but "history" look usually implies suggested or recent, here we'll just show all or none.
    // The query "user can search every thing and it respect to the items will be show" implies filtering.
    // Let's show all initially to match the "list of items" look in the second image unless the user types.
    searchResults.value = allShoes;
  }

  void searchShoes(String query) {
    searchQuery.value = query;
    if (query.isEmpty) {
      searchResults.value = allShoes;
    } else {
      searchResults.value = allShoes.where((shoe) {
        final nameLower = shoe.name.toLowerCase();
        final brandLower = shoe.brand.toLowerCase();
        final queryLower = query.toLowerCase();
        return nameLower.contains(queryLower) ||
            brandLower.contains(queryLower);
      }).toList();
    }
  }
}

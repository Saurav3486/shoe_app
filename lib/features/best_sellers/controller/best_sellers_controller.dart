import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:test/data/models/shoe_model.dart';
import 'package:test/features/home/data/shoe_data.dart';

class BestSellersController extends GetxController {
  // All shoes from data source
  final List<ShoeModel> _allShoes = ShoeData.shoes;

  // Observable list for display
  var displayedShoes = <ShoeModel>[].obs;

  // Filter/Search State
  final searchText = ''.obs;
  final priceRange = const RangeValues(0, 1000).obs;
  final selectedGender = ''.obs; // '' means all
  final selectedSize = ''.obs; // '' means all
  final selectedColor = Rxn<int>(); // Nullable int for color value

  @override
  void onInit() {
    super.onInit();
    // Initialize with all shoes
    displayedShoes.value = _allShoes;
  }

  void searchShoes(String query) {
    searchText.value = query;
    _applyFilters();
  }

  void filterByPrice(RangeValues range) {
    priceRange.value = range;
    _applyFilters();
  }

  void setGender(String gender) {
    if (selectedGender.value == gender) {
      selectedGender.value = ''; // Toggle off
    } else {
      selectedGender.value = gender;
    }
    _applyFilters();
  }

  void setSize(String size) {
    if (selectedSize.value == size) {
      selectedSize.value = ''; // Toggle off
    } else {
      selectedSize.value = size;
    }
    _applyFilters();
  }

  void setColor(int color) {
    if (selectedColor.value == color) {
      selectedColor.value = null; // Toggle off
    } else {
      selectedColor.value = color;
    }
    _applyFilters();
  }

  void resetFilters() {
    priceRange.value = const RangeValues(0, 1000);
    selectedGender.value = '';
    selectedSize.value = '';
    selectedColor.value = null;
    _applyFilters();
  }

  void _applyFilters() {
    var result = _allShoes;

    // 1. Search Filter
    if (searchText.value.isNotEmpty) {
      result = result.where((shoe) {
        return shoe.name.toLowerCase().contains(
              searchText.value.toLowerCase(),
            ) ||
            shoe.brand.toLowerCase().contains(searchText.value.toLowerCase());
      }).toList();
    }

    // 2. Price Filter
    result = result.where((shoe) {
      return shoe.price >= priceRange.value.start &&
          shoe.price <= priceRange.value.end;
    }).toList();

    // 3. Gender Filter
    if (selectedGender.value.isNotEmpty) {
      result = result.where((shoe) {
        // Simple case-insensitive match, or exact match if data is clean
        return shoe.gender.toLowerCase() ==
                selectedGender.value.toLowerCase() ||
            shoe.gender.toLowerCase() ==
                'unisex'; // Include unisex in specific gender filters?
        // Let's stick to strict match first, maybe include unisex logic later if requested.
        // Actually, usually "Men" filter shows Men + Unisex.
      }).toList();

      // Refined Logic (Optional): If User selects Men, show Men + Unisex
      if (selectedGender.value == 'Men') {
        result = result
            .where((shoe) => shoe.gender == 'Men' || shoe.gender == 'Unisex')
            .toList();
      } else if (selectedGender.value == 'Women') {
        result = result
            .where((shoe) => shoe.gender == 'Women' || shoe.gender == 'Unisex')
            .toList();
      } else {
        // Specific (e.g. if we had Kids)
        result = result
            .where((shoe) => shoe.gender == selectedGender.value)
            .toList();
      }
    }

    // 4. Size Filter
    if (selectedSize.value.isNotEmpty) {
      result = result.where((shoe) {
        return shoe.sizes.contains(selectedSize.value);
      }).toList();
    }

    // 5. Color Filter
    if (selectedColor.value != null) {
      result = result.where((shoe) {
        return shoe.colorVariants.containsKey(selectedColor.value);
      }).toList();
    }

    // Update display
    displayedShoes.value = result;
  }
}

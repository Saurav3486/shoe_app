import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test/core/constants/app_color.dart';
import 'package:test/features/best_sellers/controller/best_sellers_controller.dart';
import 'package:test/data/models/shoe_model.dart';
import 'package:test/routes/name_routes.dart';

class BestSellersPage extends StatelessWidget {
  const BestSellersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BestSellersController>();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: theme.cardColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_back_ios_new,
              size: 18,
              color: theme.iconTheme.color,
            ),
          ),
        ),
        title: Text(
          "Best Sellers",
          style: theme.textTheme.titleLarge?.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () =>
                _showFilterBottomSheet(context, controller, theme, isDark),
            icon: Icon(Icons.tune, color: theme.iconTheme.color),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, NameRoutes.search);
            },
            icon: Icon(Icons.search, color: theme.iconTheme.color),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Chips (Optional visual enhancement from design, if needed)
          // For now, search bar or just grid
          // Filter Chips (Optional visual enhancement from design, if needed)
          // For now, simple grid
          Expanded(
            child: Obx(() {
              return GridView.builder(
                padding: const EdgeInsets.all(20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7, // Adjust based on card height
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: controller.displayedShoes.length,
                itemBuilder: (context, index) {
                  return BestSellerShoeCard(
                    shoe: controller.displayedShoes[index],
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  void _showFilterBottomSheet(
    BuildContext context,
    BestSellersController controller,
    ThemeData theme,
    bool isDark,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Allow full height if needed
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      backgroundColor: theme.cardColor,
      builder: (context) {
        return Container(
          height: 503, // Fixed height as requested
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey.shade700 : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Filters",
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () => controller.resetFilters(),
                    child: const Text(
                      "RESET",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // GENDER FILTER
              Text(
                "Gender",
                style: theme.textTheme.titleMedium?.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Obx(
                () => Row(
                  children: ["Men", "Women", "Unisex"].asMap().entries.map((
                    entry,
                  ) {
                    final index = entry.key;
                    final gender = entry.value;
                    final isSelected =
                        controller.selectedGender.value == gender;
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(right: index == 2 ? 0 : 12),
                        child: GestureDetector(
                          onTap: () => controller.setGender(gender),
                          child: Container(
                            height: 48,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColor.primaryBlue
                                  : (isDark
                                        ? Colors.grey.shade800
                                        : Colors.grey.shade200),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Text(
                              gender,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : (isDark ? Colors.grey : Colors.black54),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),

              // SIZE FILTER
              Text(
                "Size",
                style: theme.textTheme.titleMedium?.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Obx(
                  () => Row(
                    children:
                        [
                          "US 7",
                          "US 8",
                          "US 9",
                          "US 10",
                          "US 11",
                          "US 12",
                          "US 13", // Added a few larger ones to compensate
                        ].map((size) {
                          final isSelected =
                              controller.selectedSize.value == size;
                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: GestureDetector(
                              onTap: () => controller.setSize(size),
                              child: Container(
                                width: 48, // Fixed Width (Square/Circle)
                                height: 48, // Fixed Height
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColor.primaryBlue
                                      : theme.cardColor,
                                  shape: BoxShape
                                      .circle, // Circular shape for size
                                  border: isSelected
                                      ? null
                                      : Border.all(
                                          color: isDark
                                              ? Colors.grey.shade700
                                              : Colors.grey.shade300,
                                        ),
                                ),
                                child: Text(
                                  size.replaceAll("US ", ""), // Shorten label
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // COLOR FILTER REMOVED

              // PRICE FILTER (Flexible space to fill remaining height or structured column)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Price",
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Obx(
                      () => Column(
                        children: [
                          RangeSlider(
                            values: controller.priceRange.value,
                            min: 0,
                            max: 1000,
                            divisions: 20,
                            activeColor: AppColor.primaryBlue,
                            inactiveColor: isDark
                                ? Colors.grey.shade700
                                : Colors.grey.shade300,
                            labels: RangeLabels(
                              "\$${controller.priceRange.value.start.round()}",
                              "\$${controller.priceRange.value.end.round()}",
                            ),
                            onChanged: controller.filterByPrice,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "\$${controller.priceRange.value.start.round()}",
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  "\$${controller.priceRange.value.end.round()}",
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    // APPLY BUTTON
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.primaryBlue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          "Apply",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class BestSellerShoeCard extends StatefulWidget {
  final ShoeModel shoe;

  const BestSellerShoeCard({super.key, required this.shoe});

  @override
  State<BestSellerShoeCard> createState() => _BestSellerShoeCardState();
}

class _BestSellerShoeCardState extends State<BestSellerShoeCard> {
  // Local state for the selected color image
  // Initialize with null to show default
  int? selectedColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Area
          Expanded(
            child: Center(
              child: Image.asset(
                // Use selected variant path if exists AND IS NOT EMPTY, else default
                (selectedColor != null &&
                        widget.shoe.colorVariants.containsKey(selectedColor) &&
                        widget.shoe.colorVariants[selectedColor!]!.isNotEmpty)
                    ? widget.shoe.colorVariants[selectedColor!]!
                    : widget.shoe.imagePath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.shopping_bag_outlined,
                    size: 60,
                    color: Colors.grey.withOpacity(0.3),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "BEST SELLER",
            style: TextStyle(
              color: Colors.blue,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            widget.shoe.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          // Price and Colors
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "\$${widget.shoe.price}",
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // Color Dots
              if (widget.shoe.colorVariants.isNotEmpty)
                Row(
                  children: widget.shoe.colorVariants.keys.map((colorValue) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedColor = colorValue;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(left: 4),
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: Color(colorValue),
                          shape: BoxShape.circle,
                          border: selectedColor == colorValue
                              ? Border.all(
                                  color: theme.iconTheme.color ?? Colors.black,
                                  width: 1,
                                ) // Active indicator
                              : null,
                        ),
                      ),
                    );
                  }).toList(),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

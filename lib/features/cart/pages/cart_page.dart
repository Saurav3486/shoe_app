import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test/core/constants/app_color.dart';
import 'package:test/core/constants/app_string.dart';
import 'package:test/features/cart/controller/cart_controller.dart';
import 'package:test/routes/name_routes.dart';

class CartPage extends GetView<CartController> {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure controller is registered if not already
    // (It should be via binding, but this is a safety check if navigated without binding)
    if (!Get.isRegistered<CartController>()) {
      Get.put(CartController());
    }

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_back_ios_new,
              size: 18,
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
        title: Text(
          "My Cart",
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.cartItems.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.shopping_cart_outlined,
                  size: 100,
                  color: Colors.grey.withOpacity(0.5),
                ),
                const SizedBox(height: 20),
                Text(
                  "Your cart is empty",
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: controller.cartItems.length,
                separatorBuilder: (_, __) => const SizedBox(height: 20),
                itemBuilder: (context, index) {
                  final item = controller.cartItems[index];
                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: isDark
                              ? Colors.transparent
                              : Colors.grey.withOpacity(0.2),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Image
                        Container(
                          width: 85,
                          height: 85,
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF1F1F1F)
                                : const Color(0xFFF7F7F9),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Center(
                            child: Image.asset(
                              item.shoe.imagePath,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  Icons.shopping_bag_outlined,
                                  size: 40,
                                  color: AppColor.primaryBlue,
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),

                        // Details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.shoe.name,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "\$${item.shoe.price.toStringAsFixed(2)}",
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 12),

                              // Quantity Controls
                              Row(
                                children: [
                                  _buildQuantityBtn(
                                    icon: Icons.remove,
                                    onTap: () =>
                                        controller.decrementQuantity(item),
                                    isDark: isDark,
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    item.quantity.toString(),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  _buildQuantityBtn(
                                    icon: Icons.add,
                                    onTap: () =>
                                        controller.incrementQuantity(item),
                                    isDark: isDark,
                                    isBlue: true, // + button is blue in design
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Delete & Size Info
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              getSizeString(item.size), // Helper for size
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 40), // Spacing
                            GestureDetector(
                              onTap: () => controller.removeFromCart(item),
                              child: Icon(
                                Icons.delete_outline,
                                color: Colors.grey.shade400,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bottom Summary
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildSummaryRow(
                    "Subtotal",
                    "\$${controller.totalAmount.toStringAsFixed(2)}",
                    theme,
                  ),
                  const SizedBox(height: 12),
                  _buildSummaryRow("Shipping", "\$20.00", theme),
                  const SizedBox(height: 12),
                  const Divider(height: 24), // Dotted line simulated
                  _buildSummaryRow(
                    "Total Cost",
                    "\$${(controller.totalAmount + 20).toStringAsFixed(2)}",
                    theme,
                    isTotal: true,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: () => Get.toNamed(
                        NameRoutes.checkout,
                        arguments: {
                          'subtotal': controller.totalAmount,
                          'shipping': 20.0,
                        },
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.primaryBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 5,
                      ),
                      child: const Text(
                        "Checkout",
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
        );
      }),
    );
  }

  String getSizeString(String sizeStr) {
    // Try to parse as double to handle "8.5" or int "40"
    final double? sizeVal = double.tryParse(sizeStr);
    if (sizeVal != null) {
      // Logic for EU sizes (38-43)
      if (sizeVal >= 38 && sizeVal <= 40) return "L";
      if (sizeVal >= 41 && sizeVal <= 42) return "XL";
      if (sizeVal >= 43) return "XXL";
    }
    return sizeStr;
  }

  Widget _buildQuantityBtn({
    required IconData icon,
    required VoidCallback onTap,
    required bool isDark,
    bool isBlue = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isBlue
              ? AppColor.primaryBlue
              : (isDark ? Colors.grey.shade800 : Colors.white),
          shape: BoxShape.circle,
          border: isBlue ? null : Border.all(color: Colors.grey.shade300),
        ),
        child: Icon(
          icon,
          size: 16,
          color: isBlue
              ? Colors.white
              : (isDark ? Colors.white : Colors.grey.shade600),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(
    String label,
    String value,
    ThemeData theme, {
    bool isTotal = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: isTotal ? theme.textTheme.titleLarge?.color : Colors.grey,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            fontSize: isTotal ? 16 : 14,
          ),
        ),
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: isTotal ? 20 : 16,
          ),
        ),
      ],
    );
  }
}

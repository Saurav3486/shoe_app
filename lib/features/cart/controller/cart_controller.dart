import 'package:flutter/material.dart';
import 'package:test/data/models/shoe_model.dart';
import 'package:test/features/cart/models/cart_item_model.dart'; // Will create this next
import 'package:get/get.dart';

class CartController extends GetxController {
  var cartItems = <CartItemModel>[].obs;

  double get totalAmount =>
      cartItems.fold(0, (sum, item) => sum + (item.shoe.price * item.quantity));

  int get itemCount => cartItems.length;

  void addToCart(ShoeModel shoe, String size, Color color) {
    // Check if item already exists with same size & color
    final index = cartItems.indexWhere(
      (item) =>
          item.shoe.id == shoe.id && item.size == size && item.color == color,
    );

    if (index >= 0) {
      incrementQuantity(cartItems[index]);
    } else {
      cartItems.add(
        CartItemModel(shoe: shoe, quantity: 1, size: size, color: color),
      );
      Get.snackbar(
        "Added to Cart",
        "${shoe.name} added to your cart",
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 1),
      );
    }
  }

  void removeFromCart(CartItemModel item) {
    cartItems.remove(item);
  }

  void incrementQuantity(CartItemModel item) {
    item.quantity++;
    cartItems.refresh();
  }

  void decrementQuantity(CartItemModel item) {
    if (item.quantity > 1) {
      item.quantity--;
      cartItems.refresh();
    } else {
      removeFromCart(item);
    }
  }

  void clearCart() {
    cartItems.clear();
  }
}

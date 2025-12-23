import 'package:flutter/material.dart';
import 'package:test/data/models/shoe_model.dart';

class CartItemModel {
  final ShoeModel shoe;
  int quantity;
  final String size;
  final Color color;

  CartItemModel({
    required this.shoe,
    required this.quantity,
    required this.size,
    required this.color,
  });
}

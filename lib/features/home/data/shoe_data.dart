import 'package:test/data/models/shoe_model.dart';

class ShoeData {
  static final List<ShoeModel> shoes = [
    ShoeModel(
      id: "1",
      name: "Nike Jordan",
      description:
          "Air Jordan is an American brand of basketball shoes athletic, casual, and style clothing produced by Nike....",
      price: 849.69,
      imagePath: "assets/images/home/nike_jordan.png",
      brand: "Nike",
      gender: "Men",
      sizes: ["US 7", 'US 8', 'US 9', 'US 10', 'US 11'],
      colorVariants: {
        0xFF42A5F5: "", // Blue
        0xFF81C784: "", // Green
      },
    ),
    ShoeModel(
      id: "2",
      name: "Nike Club Max",
      description:
          "The Nike Club Max offers superior comfort and style for everyday wear. Lightweight and durable.",
      price: 64.95,
      imagePath: "assets/images/home/nike_club_max.png",
      brand: "Nike",
      gender: "Men",
      sizes: ["US 8", 'US 9', 'US 10'],
      colorVariants: {
        0xFFE91E63: "", // Pink
        0xFF3F51B5: "", // Indigo
      },
    ),
    ShoeModel(
      id: "3",
      name: "Nike Air Max 200",
      description:
          "Experience the new Air Max 200 with more air underfoot for a soft, comfortable ride.",
      price: 64.95,
      imagePath: "assets/images/home/nike_air_max_200.png",
      brand: "Nike",
      gender: "Women",
      sizes: ["US 5", 'US 6', 'US 7'],
      colorVariants: {
        0xFF9C27B0: "", // Purple
        0xFF00BCD4: "", // Cyan
      },
    ),
    // New Dummy Data for Filters
    ShoeModel(
      id: "4",
      name: "Puma Running Light",
      description: "Lightweight running shoes for daily joggers.",
      price: 45.00,
      imagePath: "assets/images/home/puma_running_light.png",
      brand: "Puma",
      gender: "Women",
      sizes: ["US 4", "US 5", "US 6"],
      colorVariants: {
        0xFFE91E63: "", // Pink (Matched with filter)
        0xFF00BCD4: "", // Cyan
      },
    ),
    ShoeModel(
      id: "5",
      name: "Under Armour Curry",
      description: "Professional basketball shoes.",
      price: 120.00,
      imagePath: "assets/images/home/under_armour_curry.png",
      brand: "Under Armour",
      gender: "Men",
      sizes: ["US 10", "US 11", "US 12"],
      colorVariants: {
        0xFFFFD600: "", // Yellow
        0xFF000000: "", // Black
      },
    ),
    ShoeModel(
      id: "6",
      name: "Adidas Superstar",
      description: "Classic styling for everyone.",
      price: 90.00,
      imagePath: "assets/images/home/nike_air_jordan.png",
      brand: "Adidas",
      gender: "Unisex",
      sizes: ["US 6", "US 7", "US 8", "US 9", "US 10"],
      colorVariants: {
        0xFF000000: "", // Black
        0xFFFFFFFF: "", // White
      },
    ),
    ShoeModel(
      id: "7",
      name: "Nike Air Jordan",
      description: "Classic styling for everyone.",
      price: 90.00,
      imagePath: "assets/images/home/nike_air_jordan.png",
      brand: "Nike",
      gender: "Unisex",
      isNewArrival: true, // ✅ NEW ARRIVAL
    ),
  ];
}

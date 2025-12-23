class ShoeModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imagePath;
  final String brand;
  final String gender;
  final List<String> sizes;
  final Map<int, String> colorVariants;
  final bool isNewArrival; 

  ShoeModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imagePath,
    required this.brand,
    this.gender = "Men",
    this.sizes = const ["US 7", "US 8", "US 9"],
    this.colorVariants = const {},
    this.isNewArrival = false, 
  });
}

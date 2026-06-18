enum FoodStatus {
  available,
  bestSeller,
  outOfStock,
}

class FoodItem {
  final String id;
  final String name;
  final double price;
  final String description;
  final String imageUrl;
  final FoodStatus status;
  final String category;

  FoodItem({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.status,
    required this.category,
  });
}

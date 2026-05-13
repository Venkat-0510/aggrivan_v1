enum ProductQuality { gold, silver, basic }

class Product {
  final String id;
  final String title;
  final String category;
  final double price;
  final String quantity;
  final ProductQuality quality;
  final String description;
  final List<String> imageUrls;

  Product({
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    required this.quantity,
    required this.quality,
    required this.description,
    this.imageUrls = const [],
  });
}

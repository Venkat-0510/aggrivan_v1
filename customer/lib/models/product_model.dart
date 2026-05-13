class AgriProduct {
  final String id;
  final String name;
  final String category;
  final double price;
  final String quality;
  final String sellerName;
  final String sellerPhone;
  final String imageUrl;
  final String description;

  AgriProduct({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.quality,
    required this.sellerName,
    required this.sellerPhone,
    required this.imageUrl,
    required this.description,
  });
}

final mockProducts = [
  AgriProduct(
    id: '1',
    name: 'Organic Paddy Seeds',
    category: 'Seeds',
    price: 1200.0,
    quality: 'Grade A',
    sellerName: 'Kaveri Seeds Ltd',
    sellerPhone: '9000011111',
    imageUrl: 'assets/images/seeds.png',
    description: 'High yield organic paddy seeds. Resistant to common pests.',
  ),
];


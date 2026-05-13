import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductProvider with ChangeNotifier {
  final List<Product> _productList = [
    Product(
      id: '1',
      title: 'Organic Seeds',
      category: 'Seeds',
      price: 200,
      quantity: '5kg',
      quality: ProductQuality.gold,
      description: 'High quality organic seeds for better yield.',
    ),
  ];

  List<Product> get productList => [..._productList];

  void addProduct(Product product) {
    _productList.add(product);
    notifyListeners();
  }

  void deleteProduct(String id) {
    _productList.removeWhere((p) => p.id == id);
    notifyListeners();
  }
}

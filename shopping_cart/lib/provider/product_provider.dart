import 'package:flutter/material.dart';
import 'package:shopping_cart/model/productmodel.dart';

class ProductProvider extends ChangeNotifier {
  final List<Product> _products = [
    Product(
      id: 1,
      name: 'Laptop',
      price: 85000,
      image:
          'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=500',
      category: 'Electronics',
    ),
    Product(
      id: 2,
      name: 'Headphones',
      price: 3500,
      image:
          'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500',
      category: 'Electronics',
    ),
    Product(
      id: 3,
      name: 'Smart Watch',
      price: 5500,
      image:
          'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500',
      category: 'Electronics',
    ),
    Product(
      id: 4,
      name: 'Shoes',
      price: 4500,
      image: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500',
      category: 'Clothing',
    ),
    Product(
      id: 5,
      name: 'Backpack',
      price: 2500,
      image: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500',
      category: 'Accessories',
    ),
    Product(
      id: 6,
      name: 'Camera',
      price: 65000,
      image:
          'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=500',
      category: 'Electronics',
    ),
    Product(
      id: 7,
      name: 'T-Shirt',
      price: 1800,
      image:
          'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=500',
      category: 'Clothing',
    ),
    Product(
      id: 8,
      name: 'Sunglasses',
      price: 2200,
      image:
          'https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=500',
      category: 'Accessories',
    ),
  ];

  List<Product> get products => List.unmodifiable(_products);

  int _nextId = 9;

  void addProduct({
    required String name,
    required double price,
    required String image,
    required String category,
  }) {
    final product = Product(
      id: _nextId++,
      name: name,
      price: price,
      image: image,
      category: category,
    );

    _products.add(product);
    notifyListeners();
  }

  void removeProduct(int id) {
    _products.removeWhere((product) => product.id == id);
    notifyListeners();
  }
}

import 'package:flutter/material.dart';
import 'package:shopping_cart/model/productmodel.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class CartProvider extends ChangeNotifier {
  final Map<int, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();

  // Add product or increase existing quantity
  void addToCart(Product product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity++;
    } else {
      _items[product.id] = CartItem(product: product);
    }

    notifyListeners();
  }

  // Remove product completely
  void removeFromCart(int id) {
    _items.remove(id);
    notifyListeners();
  }

  // Increase quantity
  void increaseQuantity(int id) {
    if (_items.containsKey(id)) {
      _items[id]!.quantity++;
      notifyListeners();
    }
  }

  // Decrease quantity, minimum 1
  void decreaseQuantity(int id) {
    if (_items.containsKey(id)) {
      if (_items[id]!.quantity > 1) {
        _items[id]!.quantity--;
        notifyListeners();
      }
    }
  }

  // Calculate total quantity
  int get totalItems {
    return _items.values.fold(0, (sum, item) => sum + item.quantity);
  }

  // Calculate original total
  double get totalPrice {
    return _items.values.fold(
      0,
      (sum, item) => sum + (item.product.price * item.quantity),
    );
  }

  // Discount calculation
  double get discount {
    return totalPrice > 5000 ? totalPrice * 0.10 : 0;
  }

  // Final payable amount
  double get finalPrice {
    return totalPrice - discount;
  }

  // Clear cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}

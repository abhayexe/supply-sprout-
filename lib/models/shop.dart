// first_app/models/shop.dart
import 'package:flutter/foundation.dart'; // IMPORTANT: Add this import
import 'package:first_app/models/product.dart';

class Shop extends ChangeNotifier {
  // IMPORTANT: Shop must extend ChangeNotifier
  // list of products for sale
  final List<Product> _shop = [
    Product(name: "Product 1", price: 300, description: "aa"),
    Product(name: "Product 2", price: 400, description: "aa"),
    Product(name: "Product 3", price: 150, description: "aa"),
    Product(name: "Product 4", price: 200, description: "aa"),
  ];

  // user cart
  final List<Product> _cart =
      []; // It's good practice to make this final too if not reassigning the list itself

  // getter for product list
  List<Product> get shopProducts =>
      _shop; // Changed from 'shop' to 'shopProducts' to match usage in shop_page.dart
  List<Product> get cart => _cart;

  // add item to cart
  void addtoCart(Product item) {
    _cart.add(item);
    notifyListeners(); // IMPORTANT: Notify listeners when cart changes
  }

  // remove item from cart
  void removeFromCart(Product item) {
    _cart.remove(item);
    notifyListeners(); // IMPORTANT: Notify listeners when cart changes
  }
}

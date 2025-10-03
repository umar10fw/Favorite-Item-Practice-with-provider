import 'package:flutter/material.dart';

import '../Model/productmodel.dart';

class ShoppingCartProvider extends ChangeNotifier{

  final List<Product> _cartItems = [];

  List<Product> get cartItem => _cartItems;

  void addToCart(Product product){
    _cartItems.add(product);
    notifyListeners();
  }
  void removeFromCart(Product product){
    _cartItems.remove(product);
    notifyListeners();
  }

  double get totalPrice{
    double total = 0;
    for(var item in _cartItems){
      total += double.parse(item.price.replaceAll("\$", ""));
    }
    return total;
  }

}
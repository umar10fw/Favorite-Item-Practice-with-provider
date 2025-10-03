import 'package:flutter/material.dart';

class FavorItemProvider extends ChangeNotifier {

  final List<Map<String, String>> _favorites = [];

  List<Map<String, String>> get favorites => _favorites;

  bool isFavorite(Map<String, String> product) {
    return _favorites.contains(product);
  }

  void toggleFavorite(Map<String, String> product) {
    if (_favorites.contains(product)) {
      _favorites.remove(product);
    } else {
      _favorites.add(product);
    }
    notifyListeners();
  }
}

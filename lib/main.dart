import 'package:flutter/material.dart';
import 'package:practise_with_provider/ui/favorite_item/CarList.dart';
import 'package:provider/provider.dart';
import 'data/provider/favoriteItem_provider.dart';
import 'data/provider/shoppingcart_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => FavorItemProvider()),
        ChangeNotifierProvider(create: (context) => ShoppingCartProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Car Shop',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: StaggeredShopPage(), // ✅ Now this has a Navigator
    );
  }
}

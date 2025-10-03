import 'package:flutter/material.dart';
import 'package:practise_with_provider/ui/favorite_item/favoriteItem.dart';
import 'package:provider/provider.dart';
import 'data/provider/favoriteItem_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => FavorItemProvider(),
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

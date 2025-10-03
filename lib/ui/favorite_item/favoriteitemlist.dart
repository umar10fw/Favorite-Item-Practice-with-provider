import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/provider/favoriteItem_provider.dart';

class FavoriteItemList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Favorite Cars"),
        centerTitle: true,
      ),
      body: Consumer<FavorItemProvider>(
        builder: (ctx, provider, child) {
          final favorites = provider.favorites;

          if (favorites.isEmpty) {
            return Center(child: Text("No favorites yet ❤️"));
          }

          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final car = favorites[index];
              return Card(
                margin: EdgeInsets.all(10),
                child: ListTile(
                  leading: Image.network(car["image"]!, width: 60, fit: BoxFit.cover),
                  title: Text(car["name"]!),
                  subtitle: Text(car["price"]!, style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                  trailing: Icon(Icons.favorite, color: Colors.red),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

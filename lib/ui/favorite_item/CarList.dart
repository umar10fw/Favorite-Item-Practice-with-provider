import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:practise_with_provider/data/Model/productmodel.dart';
import 'package:practise_with_provider/data/provider/shoppingcart_provider.dart';
import 'package:practise_with_provider/ui/favorite_item/favoriteitemlist.dart';
import 'package:practise_with_provider/ui/shoping_cart/shoping_cart_list.dart';
import 'package:provider/provider.dart';

import '../../data/provider/favoriteItem_provider.dart';

class StaggeredShopPage extends StatelessWidget {
  // Random generator
  final Random _random = Random();

  // Some sample car names
  final List<String> carNames = [
    "Toyota Corolla",
    "Honda Civic",
    "BMW X5",
    "Mercedes Benz",
    "Audi A6",
    "Ford Mustang",
    "Chevrolet Cruze",
    "Tesla Model S",
    "Kia Sportage",
    "Hyundai Elantra"
  ];

  // Sample product images
  final List<String> carImages = [
    "https://cdn.images.express.co.uk/img/dynamic/24/590x/VW-GOLF-2017-871911.jpg?r=1686998680160",
    "https://cdn.pixabay.com/photo/2015/10/01/19/05/car-967470_1280.png",
    "https://www.usatoday.com/gcdn/-mm-/29bd8e133ab561e957a19005a7fab827f0b38350/c=468-534-2520-1692/local/-/media/USATODAY/GenericImages/2014/08/29/1409346657000-2014-Chevrolet-CruzeRS-010-1-.jpg?width=660&height=373&fit=crop&format=pjpg&auto=webp",
    "https://cdn.pixabay.com/photo/2015/10/01/17/17/car-967387_960_720.png",
    "https://res.cloudinary.com/total-dealer/image/upload/w_640,f_auto,q_80/v1699172387/td_next/better-car-company/vw-goft_ynzgt9"
  ];

  // Generate random product list
  List<Map<String, String>> generateProducts(int count) {
    return List.generate(count, (index) {
      return {
        "image": carImages[_random.nextInt(carImages.length)],
        "price": "\$${(10000 + _random.nextInt(90000)).toString()}",
        "name": carNames[_random.nextInt(carNames.length)],
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> products = generateProducts(12);

    return Scaffold(
      appBar: AppBar(
        title: Text("Car Shop"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FavoriteItemList(),
                  ));
            },
            icon: Icon(Icons.favorite),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ShopingCartList(),
                  ));
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: Column(
        children: [
          // 🔍 Search Bar

          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search cars...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
          // 🛍️ Staggered GridView
          Expanded(
            child: MasonryGridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              padding: EdgeInsets.all(10),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return Stack(
                  children: [
                    Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                      elevation: 4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Car Image
                          ClipRRect(
                            borderRadius:
                                BorderRadius.vertical(top: Radius.circular(15)),
                            child: Image.network(
                              product["image"]!,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(height: 8),
                          // Car Name
                          Text(
                            product["name"]!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 5),
                          // Price
                          Text(
                            product["price"]!,
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.green),
                          ),
                          SizedBox(height: 8),
                          // Buttons
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  final cartProvider = Provider.of<ShoppingCartProvider>(context,listen: false);
                                  cartProvider.addToCart(Product(name: product['name']!, image: product['image']!, price: product['price']!));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text("${product["name"]} added to cart")),
                                  );
                                },
                                child: Text("Cart"),
                                style: ElevatedButton.styleFrom(
                                  minimumSize: Size(60, 35),
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {},
                                child: Text("Shop"),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white60,
                                  minimumSize: Size(60, 35),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                        ],
                      ),
                    ),
                    // ❤️ Favorite Button
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Consumer<FavorItemProvider>(
                        builder: (ctx, provider, child) {
                          final isFav = provider.isFavorite(product);
                          return CircleAvatar(
                            backgroundColor: Colors.white,
                            child: IconButton(
                              onPressed: () {
                                provider.toggleFavorite(product);
                              },
                              icon: isFav
                                  ? Icon(Icons.favorite, color: Colors.red)
                                  : Icon(Icons.favorite_border,
                                      color: Colors.grey),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

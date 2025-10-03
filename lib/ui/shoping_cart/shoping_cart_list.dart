import 'package:flutter/material.dart';
import 'package:practise_with_provider/data/provider/shoppingcart_provider.dart';
import 'package:provider/provider.dart';

class ShopingCartList extends StatelessWidget {
  const ShopingCartList({super.key});

  @override
  Widget build(BuildContext context) {

    final cartProvider = Provider.of<ShoppingCartProvider>(context);

    return Scaffold(
        appBar: AppBar(
          title: const Text("Shopping Cart"),
          centerTitle: true,
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                  itemCount: cartProvider.cartItem.length, // show 3 same cards (static)
                  padding: const EdgeInsets.all(12),
                  itemBuilder: (context, index) {
                    final product = cartProvider.cartItem[index];
                    return Card(
                      color: Colors.purple.shade50,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Image
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                product.image,
                                height: 70,
                                width: 70,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Product details
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.name,
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold, fontSize: 16),
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    product.price,
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold, fontSize: 16),
                                  ),
                                ],
                              ),
                            ),
                            // Close button
                            IconButton(
                              icon: Icon(Icons.close),
                              onPressed: () {
                                cartProvider.removeFromCart(product);
                              },
                            ),

                          ],
                        ),
                      ),
                    );
                  }),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Price Details Heading
                    Text(
                      "Price Details",
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),

                    // Total Product Price Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          "Total Product Price",
                          style: TextStyle(
                              color: Colors.black54, fontSize: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    // Order Total Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Order Total",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16),
                        ),
                        Text(
                          "\$${cartProvider.totalPrice.toStringAsFixed(2)}",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Continue Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          // handle continue action
                        },
                        child: const Text(
                          "Continue",
                          style: TextStyle(
                              color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ));
  }
}

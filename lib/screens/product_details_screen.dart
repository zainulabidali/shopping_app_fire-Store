import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/products_provider.dart';
import '../providers/cart_provider.dart';

class ProductDetailsScreen extends StatelessWidget {
  static const routeName = '/product-details';
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productId = ModalRoute.of(context)!.settings.arguments as String;
    final product = Provider.of<ProductsProvider>(context, listen: false)
        .findById(productId);
    final cart = Provider.of<CartProvider>(context, listen: false);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                height: 350,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5DC), // Creme light color
                  borderRadius: BorderRadius.circular(20), // Rounded corners
                ),
                child: Stack(
                  children: [
                    // Product Image
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.network(
                          product.imageUrl,
                          height: 350,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    // Back button (top left)
                    Positioned(
                      top: 16,
                      left: 16,
                      child: CircleAvatar(
                        backgroundColor: Colors.white.withOpacity(0.8),
                        child: IconButton(
                          icon:
                              const Icon(Icons.arrow_back, color: Colors.black),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                    ),

                    // Favorite button (top right)
                    Positioned(
                      top: 16,
                      right: 16,
                      child: CircleAvatar(
                        backgroundColor: Colors.white.withOpacity(0.8),
                        child: IconButton(
                          icon: const Icon(Icons.favorite, color: Colors.red),
                          onPressed: () {},
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: Text(
                      product.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '₹${product.price}',
                    style: const TextStyle(
                      fontSize: 18,
                      color: Color.fromARGB(221, 137, 126, 126),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 0),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                'Nike Air Zoom Pegasus 39 – Lightweight, breathable, with soft cushioning and durable grip. Perfect for running and everyday wear.',
                textAlign: TextAlign.start,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color.fromARGB(221, 91, 89, 89),
                ),
              ),
            ),

            // ElevatedButton.icon(
            //   icon: const Icon(Icons.add_shopping_cart),
            //   label: const Text('Add to Cart'),
            //   onPressed: () {
            //     cart.addItem(product.id, product.title, product.price);
            //     ScaffoldMessenger.of(context).showSnackBar(
            //       const SnackBar(content: Text('Added to Cart')),
            //     );
            //   },
            // ),
          ],
        ),
      ),
    );
  }
}

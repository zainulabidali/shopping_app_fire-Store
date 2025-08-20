import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../widgets/cart_item_widget.dart';

class CartScreen extends StatelessWidget {
  static const routeName = '/cart';
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(15),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total', style: TextStyle(fontSize: 20)),
                  const Spacer(),
                  Chip(label: Text('\₹${cart.totalAmount.toStringAsFixed(2)}')),
                  TextButton(
                    onPressed: () {
                      cart.clear();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Clear')),
                      );
                    },
                    child: const Text(
                      'Clear',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (ctx, i) {
                final productId = cart.items.keys.toList()[i];
                final item = cart.items.values.toList()[i];
                return CartItemWidget(
                  productId: productId,
                  id: item.id,
                  title: item.title,
                  price: item.price,
                  quantity: item.quantity,
                  imageUrl:
                      "https://assets.ajio.com/medias/sys_master/root/20240506/zYT1/6638f1fc16fd2c6e6aed2395/-473Wx593H-460941938-white-MODEL2.jpg",
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

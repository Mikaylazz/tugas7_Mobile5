import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart_model.dart';
import 'cart_page.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> products = [
      Product('Foundation'),
      Product('Concealer'),
      Product('Loose Powder'),
      Product('Blush On'),
      Product('Highlighter'),
      Product('Eyeshadow Palette'),
      Product('Lipstick'),
      Product('Lip Tint'),
      Product('Mascara'),
      Product('Eyebrow Pencil'),
    ];

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 226, 215, 215),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 119, 164),
        title: const Text('Daftar Produk Make Up'),
        titleTextStyle: TextStyle(
          color: const Color.fromARGB(255, 235, 230, 230),
          fontWeight: FontWeight.bold,
          fontSize: 22,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Consumer<CartModel>(
              builder: (context, cart, child) {
                return Badge(
                  label: Text('${cart.totalItems}'),
                  isLabelVisible: cart.totalItems > 0,
                  child: IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CartPage()),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            title: Text(product.name),
            trailing: IconButton(
              icon: const Icon(Icons.add_shopping_cart),
              onPressed: () {
                Provider.of<CartModel>(context, listen: false).add(product);
              },
            ),
          );
        },
      ),
    );
  }
}

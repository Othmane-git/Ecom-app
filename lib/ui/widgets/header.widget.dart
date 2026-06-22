import 'package:ecom_app/ui/pages/cart.page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ecom_app/application/providers/product.providers.dart';

class CartBadge extends ConsumerWidget {
  const CartBadge({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cardProducts = ref.watch(cartProvider);
    return Stack(
      children: [
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context)
                => CardProductsPage()),
            );
          },
          icon: Icon(Icons.shopping_cart),
        ),
        Positioned(
          top: 0,
          left: 0,
          child: Container(
            width: 20,
            alignment: Alignment.center,
            height: 20,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.deepOrange,
            ),
            child: Text(
              cardProducts.length.toString(),
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
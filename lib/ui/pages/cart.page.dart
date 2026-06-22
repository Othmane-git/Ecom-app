import 'package:ecom_app/application/providers/cart.providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartPage extends ConsumerWidget {
  const CartPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cardProducts = ref.watch(cartProvider).toList();
    return Scaffold(
      appBar: AppBar(
        title: Text("Cart"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) => ListTile(
                title: Row(
                  children: [
                    Text("${cardProducts[index].name}"),
                  ],
                ),
              ),
              separatorBuilder: (context, index) => Divider(),
              itemCount: cardProducts.length,
            ),
          ),
        ],
      ),
    );
  }
}
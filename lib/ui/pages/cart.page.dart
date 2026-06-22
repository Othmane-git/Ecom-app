import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ecom_app/ui/widgets/header.widget.dart';
import 'package:ecom_app/application/providers/product.providers.dart';

class CardProductsPage extends ConsumerWidget {
  const CardProductsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(cartProvider).toList();
    return Scaffold(
      appBar: AppBar(
        title: Text("Card Page"),
        actions: [
          if (ref.watch(selectedCountProvider) > 0)
            IconButton(
              onPressed: () {
                ref
                    .read(cartProvider.notifier)
                    .deleteSelectedProducts();
              },
              icon: Icon(Icons.delete),
            ),
          CartBadge(),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "Total : ${ref.watch(cartTotalProvider)} MAD",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Expanded(
              child: ListView.separated(
                separatorBuilder: (context, index) => Divider(height: 2),
                itemCount: products.length,
                itemBuilder:
                    (context, index) => ListTile(
                      onLongPress:
                          () => {
                            ref
                                .read(cartProvider.notifier)
                                .selectProduct(products[index]),
                          },
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          products[index].selected
                              ? Icon(Icons.check_box_outlined)
                              : Icon(Icons.check_box_outline_blank),
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: AssetImage(products[index].photo),
                          ),
                          Text(products[index].name),
                          Text(products[index].price.toString()),
                          Text(products[index].quantity.toString()),
                          Row(
                            spacing: 0,
                            children: [
                              IconButton(
                                onPressed: () {
                                  ref
                                      .read(
                                        cartProvider.notifier,
                                      )
                                      .removeUnitFromQuantity(products[index]);
                                }, icon: Icon(Icons.remove_circle),
                              ),
                              IconButton(
                                onPressed: () {
                                  ref
                                      .read(
                                        cartProvider.notifier,
                                      )
                                      .addUnitToQuantity(products[index]);
                                },
                                icon: Icon(Icons.add_circle),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
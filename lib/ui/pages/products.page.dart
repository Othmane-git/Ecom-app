import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ecom_app/ui/widgets/header.widget.dart';
import 'package:ecom_app/application/providers/product.providers.dart';

class ProductsPage extends ConsumerWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products =
        ref.watch(filteredProductsProvider);
    final cardProducts =
        ref.watch(cartProvider).toList();
    late final searchEditingController = TextEditingController(
      text: ref.watch(searchQueryProvider),
    );
    return Scaffold(
      appBar: AppBar(
        title: Text("Products"),
        actions: [CartBadge()]),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: searchEditingController,
                      decoration: InputDecoration(hintText: "Search Products"),
                      onFieldSubmitted:
                          (value) =>
                              ref.read(searchQueryProvider.notifier)
                                  .state = value,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      ref.read(searchQueryProvider.notifier).state =
                          searchEditingController.text;
                    },
                    icon: Icon(Icons.search_rounded),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: products.length,
                itemBuilder:
                    (context, index) => ListTile(
                      title: Card(
                        color: Colors.white,
                        child: IntrinsicHeight(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(products[index].photo, width: 200),
                                VerticalDivider(),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      "${products[index].id}",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      products[index].name,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text("${products[index].price} MAD"),
                                    Text("${products[index].quantity} Units"),
                                    if (!cardProducts.contains(products[index]))
                                      TextButton(
                                        onPressed: () {
                                          ref.read(cartProvider.notifier,)
                                              .addProduct(products[index]);
                                        },
                                        child: Text('Add'),
                                      ),
                                    if (cardProducts.contains(products[index]))
                                      TextButton(
                                        onPressed: () {
                                          ref.read(cartProvider.notifier,)
                                              .deleteProduct(products[index]);
                                        },
                                        child: Text('Remove'),
                                      ),
                                  ],
                                ),
                                IconButton(
                                  onPressed: () {
                                    ref.read(cartProvider.notifier,)
                                        .deleteProduct(products[index]);
                                  },
                                  icon: Icon(Icons.delete),
                                ),
                              ],
                            ),
                          ),
                        ),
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
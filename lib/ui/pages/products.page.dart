import 'package:ecom_app/application/providers/cart.providers.dart';
import 'package:ecom_app/ui/pages/cart.page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ecom_app/application/providers/products.providers.dart';

class ProductsPage extends ConsumerWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allProducts = ref.watch(searchProductsProvider);
    final keyword = ref.watch(searchKeywordStateProvider);
    final cart = ref.watch(cartProvider);
    TextEditingController searchProductsController = TextEditingController(
      text: keyword,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text("Products"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartPage()),
              );
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      onFieldSubmitted: (value) {
                        ref.read(searchKeywordStateProvider.notifier).state =
                            value;
                      },
                      controller: searchProductsController,
                      decoration: InputDecoration(
                        hintText: "Product name search",
                        border: OutlineInputBorder(
                          borderSide: BorderSide(width: 1),
                        ),
                      ),
                    ),
                  ),
                  IconButton(onPressed: () {
                    String kw = searchProductsController.text;
                    ref.read(searchKeywordStateProvider.notifier).state = kw;
                  }, icon: Icon(Icons.search)),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) => ListTile(
                  title: Card.outlined(
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(allProducts[index].photo, width: 100),
                            VerticalDivider(width: 1),
                            Column(
                              children: [
                                Text("${allProducts[index].id}"),
                                Text("${allProducts[index].name}"),
                                Text("${allProducts[index].price} MAD"),
                                Text("${allProducts[index].quantity} Units"),
                                if (!cart.contains(allProducts[index]))
                                TextButton(
                                  onPressed: () {
                                    ref.read(cartProvider.notifier).addProduct(allProducts[index]);
                                  },
                                  child: Text("Add to cart"),
                                )
                                else
                                 TextButton(
                                  onPressed: () {
                                    ref.read(cartProvider.notifier).removeProduct(allProducts[index]);
                                  },
                                  child: Text("Remove from cart"),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                separatorBuilder: (context, index) => Divider(),
                itemCount: allProducts.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

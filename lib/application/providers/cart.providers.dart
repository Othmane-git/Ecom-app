import 'package:ecom_app/domain/product.model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartNotifier extends Notifier<Set<Product>> {
  @override
  Set<Product> build() {
    return {};
  }

  void addProduct(Product product) {
    state = {...state, product};
  }

  void removeProduct(Product product) {
    state = state.where((p) => p != product).toSet();
  }
}

final cartProvider = NotifierProvider<CartNotifier, Set<Product>>(
  () => CartNotifier(),
);
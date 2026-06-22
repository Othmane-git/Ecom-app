import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ecom_app/domain/product.model.dart';
import 'package:ecom_app/data/product.repository.dart';
import 'package:flutter_riverpod/legacy.dart';

class CartNotifier extends Notifier<Set<Product>> {
  ProductRepository productRepository = ProductRepository();
  @override
  build() {
    return {};
  }

  void addProduct(Product prod) {
    var product = productRepository.addNewProduct(prod);
    state = {...state, product};
  }

  void deleteProduct(Product prod) {
    state = state.where((p) => p.id != prod.id).toSet();
  }

  void deleteSelectedProducts() {
    state = state.where((p) => p.selected == false).toSet();
  }

  void addUnitToQuantity(Product prod) {
    final newProduct = prod.copyWith(quantity: prod.quantity + 1);
    state = state.map((p) => (p != prod) ? p : newProduct).toSet();
  }

  void selectProduct(Product prod) {
    final newProduct = prod.copyWith(selected: !prod.selected);
    state = state.map((p) => (p != prod) ? p : newProduct).toSet();
  }

  void removeUnitFromQuantity(Product prod) {
    final newProduct = prod.copyWith(
      quantity: prod.quantity > 1 ? prod.quantity - 1 : prod.quantity,
    );
    state = state.map((p) => (p != prod) ? p : newProduct).toSet();
  }

  void loadAllProducts() {
    var prods = productRepository.getAllProducts();
    state = prods.toSet();
  }
}

final cartProvider = NotifierProvider<CartNotifier, Set<Product>>(
  () => CartNotifier(),
);

final cartTotalProvider = Provider((ref) {
  double total = 0;
  final products = ref.watch(cartProvider);
  for (Product p in products) {
    total = total += (p.quantity * p.price);
  }
  return total;
});

final selectedCountProvider = Provider((ref) {
  final products = ref.watch(cartProvider);
  return products.where((p) => p.selected == true).length;
});

final searchQueryProvider = StateProvider<String>((ref) {
  return "";
});

final filteredProductsProvider = Provider.autoDispose((ref) {
  final kw = ref.watch(searchQueryProvider);
  final products = ref.read(productsRepoProvider).searchProducts(kw);
  return products;
});

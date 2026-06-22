import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ecom_app/domain/product.model.dart';

class ProductRepository {
  List<Product> items = [
    Product(id: 1, name: "Computer", price: 22000, photo: "",),
    Product(id: 2, name: "Printer", price: 800, photo: ""),
    Product(id: 3, name: "Smart Phone", price: 1100, photo: "",),
  ];
  List<Product> getAllProducts() {
    return items;
  }

  Product addNewProduct(Product prod) {
    items.add(prod);
    return prod;
  }
  void deleteProduct(Product prod) {
    items.where((p) => p.id != prod.id).toList();
  }
  List<Product> searchProducts(String keyword) {
    final prods = items.where((p) => p.name.contains(keyword)).toList();
    return prods;
  }
}

final productsRepoProvider = Provider<ProductRepository>(
  (ref) => ProductRepository(),
);
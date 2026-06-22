import 'package:ecom_app/domain/product.model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductsRepository {
  final List<Product> products = [
    Product(
      id: 1,
      name: "Computer",
      price: 3200,
      quantity: 2,
      photo: "",
      selected: false,
    ),
    Product(
      id: 2,
      name: "Keyboard",
      price: 450,
      quantity: 5,
      photo: "",
      selected: false,
    ),
    Product(
      id: 3,
      name: "Mouse",
      price: 200,
      quantity: 10,
      photo: "",
      selected: false,
    ),
    Product(
      id: 4,
      name: "Monitor",
      price: 1800,
      quantity: 3,
      photo: "",
      selected: false,
    ),
  ];

  List<Product> getAllProducts() {
    return products;
  }

  List<Product> searchProducts(String keyword) {
    final result = products
        .where((p) => p.name.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
    return result;
  }
}

final productRepositoryProvider = Provider((ref) => ProductsRepository());

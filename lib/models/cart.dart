import 'package:day34/models/product.dart';
import 'package:flutter/foundation.dart';

/// Panier partagé entre les pages, gardé en mémoire.
class Cart extends ChangeNotifier {
  static const double shippingFee = 5.99;

  // Clé : nom du produit, car les objets Product sont recréés à chaque chargement.
  final Map<String, int> _counts = {};
  final Map<String, Product> _products = {};

  List<Product> get products => _products.values.toList();
  bool get isEmpty => _products.isEmpty;
  int countOf(Product product) => _counts[product.name] ?? 0;
  double get shipping => isEmpty ? 0 : shippingFee;
  double get total =>
      products.fold(shipping, (double sum, p) => sum + p.price * countOf(p));

  void add(Product product) {
    _products[product.name] = product;
    _counts[product.name] = countOf(product) + 1;
    notifyListeners();
  }

  void removeOne(Product product) {
    if (countOf(product) <= 1) return remove(product);
    _counts[product.name] = countOf(product) - 1;
    notifyListeners();
  }

  void remove(Product product) {
    _products.remove(product.name);
    _counts.remove(product.name);
    notifyListeners();
  }

  void clear() {
    _products.clear();
    _counts.clear();
    notifyListeners();
  }
}

final cart = Cart();

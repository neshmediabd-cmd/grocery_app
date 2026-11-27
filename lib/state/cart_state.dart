import 'package:flutter/foundation.dart';
import '../data/sample_products.dart';
import '../models/product.dart';

class CartState extends ChangeNotifier {
  final Map<String, int> _qty = {};

  static const double freeDeliveryAbove = 500;
  static const double deliveryFee = 30;

  int qtyOf(String id) => _qty[id] ?? 0;

  int get count => _qty.values.fold(0, (a, b) => a + b);

  List<MapEntry<Product, int>> get items => _qty.entries
      .map((e) => MapEntry(sampleProducts.firstWhere((p) => p.id == e.key), e.value))
      .toList();

  double get subtotal =>
      items.fold(0.0, (sum, e) => sum + e.key.price * e.value);

  double get delivery =>
      (subtotal == 0 || subtotal >= freeDeliveryAbove) ? 0 : deliveryFee;

  double get total => subtotal + delivery;

  void add(Product p) {
    _qty[p.id] = qtyOf(p.id) + 1;
    notifyListeners();
  }

  void remove(Product p) {
    final q = qtyOf(p.id);
    if (q <= 1) {
      _qty.remove(p.id);
    } else {
      _qty[p.id] = q - 1;
    }
    notifyListeners();
  }

  void clear() {
    _qty.clear();
    notifyListeners();
  }
}

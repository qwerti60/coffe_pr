import 'package:flutter/foundation.dart';

import '../models/product.dart';

class CartLine {
  CartLine({required this.product, this.qty = 1});

  final Product product;
  int qty;
}

class CartModel extends ChangeNotifier {
  final List<CartLine> _lines = [];

  List<CartLine> get lines => List.unmodifiable(_lines);

  int get totalRub =>
      _lines.fold(0, (sum, line) => sum + line.product.priceRub * line.qty);

  int get itemCount => _lines.fold(0, (sum, line) => sum + line.qty);

  CartLine? _lineFor(String productId) {
    for (final l in _lines) {
      if (l.product.id == productId) return l;
    }
    return null;
  }

  void add(Product product, {int qty = 1}) {
    final existing = _lineFor(product.id);
    if (existing != null) {
      existing.qty += qty;
    } else {
      _lines.add(CartLine(product: product, qty: qty));
    }
    notifyListeners();
  }

  void setQty(Product product, int qty) {
    final line = _lineFor(product.id);
    if (line == null) return;
    if (qty <= 0) {
      _lines.remove(line);
    } else {
      line.qty = qty;
    }
    notifyListeners();
  }

  void remove(Product product) {
    _lines.removeWhere((l) => l.product.id == product.id);
    notifyListeners();
  }

  void clear() {
    _lines.clear();
    notifyListeners();
  }
}

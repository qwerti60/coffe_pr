import 'package:flutter/material.dart';

import '../state/cart_model.dart';

/// Доступ к [CartModel] из дерева виджетов (прототип без сторонних DI).
class CartScope extends InheritedNotifier<CartModel> {
  const CartScope({super.key, required CartModel cart, required super.child})
      : super(notifier: cart);

  static CartModel of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<CartScope>();
    assert(scope != null, 'CartScope не найден выше по дереву');
    return scope!.notifier!;
  }

  static CartModel read(BuildContext context) {
    final scope = context.findAncestorWidgetOfExactType<CartScope>();
    assert(scope != null, 'CartScope не найден');
    return scope!.notifier!;
  }
}

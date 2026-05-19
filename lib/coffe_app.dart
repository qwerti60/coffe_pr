import 'package:flutter/material.dart';

import 'cart_scope.dart';
import 'screens/shell/main_shell.dart';
import 'state/cart_model.dart';
import 'theme/coffe_theme.dart';

class CoffeApp extends StatelessWidget {
  const CoffeApp({super.key, required this.cart});

  final CartModel cart;

  @override
  Widget build(BuildContext context) {
    return CartScope(
      cart: cart,
      child: MaterialApp(
        title: 'Кофе — прототип',
        debugShowCheckedModeBanner: false,
        theme: buildCoffeTheme(),
        home: const MainShell(),
      ),
    );
  }
}

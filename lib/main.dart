import 'package:flutter/material.dart';

import 'coffe_app.dart';
import 'state/cart_model.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(CoffeApp(cart: CartModel()));
}

import 'package:flutter_test/flutter_test.dart';

import 'package:coffe_pr/coffe_app.dart';
import 'package:coffe_pr/state/cart_model.dart';

void main() {
  testWidgets('Прототип: отображается каталог', (WidgetTester tester) async {
    await tester.pumpWidget(CoffeApp(cart: CartModel()));

    expect(find.text('Каталог'), findsWidgets);
    expect(find.text('Эфиопия Иргачиф'), findsOneWidget);
  });
}

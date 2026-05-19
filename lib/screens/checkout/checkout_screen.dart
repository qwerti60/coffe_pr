import 'package:flutter/material.dart';

import '../../cart_scope.dart';
import 'order_success_screen.dart';

/// М-02: оформление (доставка / самовывоз, контакты — макет).
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _deliveryMode = 0; // 0 доставка, 1 самовывоз
  final _name = TextEditingController(text: 'Иван Иванов');
  final _phone = TextEditingController(text: '+7 900 000-00-00');
  final _address = TextEditingController(text: 'г. Тюмень, ул. Примерная, 1');

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _address.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Оформление')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Способ получения', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<int>(
            segments: const [
              ButtonSegment(value: 0, label: Text('Доставка'), icon: Icon(Icons.local_shipping_outlined)),
              ButtonSegment(value: 1, label: Text('Самовывоз'), icon: Icon(Icons.store_mall_directory_outlined)),
            ],
            selected: {_deliveryMode},
            onSelectionChanged: (s) => setState(() => _deliveryMode = s.first),
          ),
          if (_deliveryMode == 0) ...[
            const SizedBox(height: 16),
            TextField(controller: _address, decoration: const InputDecoration(labelText: 'Адрес доставки')),
          ],
          const SizedBox(height: 24),
          Text('Контакты', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          TextField(controller: _name, decoration: const InputDecoration(labelText: 'Имя')),
          const SizedBox(height: 12),
          TextField(
            controller: _phone,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Телефон'),
          ),
          const SizedBox(height: 24),
          Text('Состав', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          ...cart.lines.map(
            (l) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.product.name),
              trailing: Text('${l.product.priceRub * l.qty} ₽'),
            ),
          ),
          const Divider(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('К оплате'),
              Text('${cart.totalRub} ₽', style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () async {
              await Navigator.of(context).pushReplacement(
                MaterialPageRoute<void>(builder: (_) => const OrderSuccessScreen()),
              );
            },
            child: const Text('Подтвердить заказ'),
          ),
        ],
      ),
    );
  }
}

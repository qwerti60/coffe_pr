import 'package:flutter/material.dart';

import '../../cart_scope.dart';

/// Подтверждение после оформления (В-04 / М-02).
class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.read(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Заказ принят')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(Icons.check_circle_rounded, size: 80, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 16),
            Text(
              'Спасибо!',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              'Заказ K-2026 создан. Менеджер свяжется с вами для уточнения (прототип).',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const Spacer(),
            FilledButton(
              onPressed: () {
                cart.clear();
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text('В каталог'),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../data/mock_data.dart';
import 'order_detail_screen.dart';

/// М-05: история заказов.
class OrdersHistoryScreen extends StatelessWidget {
  const OrdersHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Мои заказы')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: mockOrders.length,
        separatorBuilder: (context, _) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          final o = mockOrders[i];
          return Card(
            child: ListTile(
              title: Text('Заказ ${o.id}'),
              subtitle: Text('${o.dateLabel} · ${o.statusLabel}'),
              trailing: Text('${o.totalRub} ₽'),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => OrderDetailScreen(orderId: o.id)),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../data/mock_data.dart';

/// М-05: детализация заказа.
class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context) {
    final o = mockOrders.firstWhere((e) => e.id == orderId, orElse: () => mockOrders.first);

    return Scaffold(
      appBar: AppBar(title: Text('Заказ ${o.id}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Статус'),
            trailing: Chip(label: Text(o.statusLabel)),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Дата'),
            subtitle: Text(o.dateLabel),
          ),
          const Divider(),
          Text('Состав (мок)', style: Theme.of(context).textTheme.titleSmall),
          ...mockProducts.take(2).map(
                (p) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(p.name),
                  trailing: Text('${p.priceRub} ₽'),
                ),
              ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Итого'),
              Text('${o.totalRub} ₽', style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Повтор заказа — при согласовании в MVP')),
              );
            },
            icon: const Icon(Icons.replay_rounded),
            label: const Text('Повторить заказ'),
          ),
        ],
      ),
    );
  }
}

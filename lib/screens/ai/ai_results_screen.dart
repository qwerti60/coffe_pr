import 'package:flutter/material.dart';

import '../../cart_scope.dart';
import '../../data/mock_data.dart';
import '../../models/product.dart';
import '../../state/cart_model.dart';
import '../catalog/product_detail_screen.dart';

/// М-06: результаты ИИ-подбора.
class AiResultsScreen extends StatelessWidget {
  const AiResultsScreen({super.key, required this.prefsSummary});

  final String prefsSummary;

  @override
  Widget build(BuildContext context) {
    final picks = mockAiPicks();
    final cart = CartScope.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Рекомендации')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Учтено: $prefsSummary', style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 16),
          ...picks.map((p) => _RecommendationCard(product: p, cart: cart)),
        ],
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard({required this.product, required this.cart});

  final Product product;
  final CartModel cart;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(product.name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(
              _blurb(product),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text('${product.priceRub} ₽', style: Theme.of(context).textTheme.titleSmall),
                const Spacer(),
                OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => ProductDetailScreen(product: product)),
                    );
                  },
                  child: const Text('Карточка'),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () {
                    cart.add(product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('«${product.name}» в корзине')),
                    );
                  },
                  child: const Text('В корзину'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _blurb(Product p) {
    switch (p.id) {
      case 'p1':
        return 'Подходит под фильтр и яркий вкус: отмеченная кислинка и лёгкое тело.';
      case 'p2':
        return 'Сбалансированная база для эспрессо и молочных напитков.';
      case 'p3':
        return 'Универсальная средняя обжарка с ягодным акцентом.';
      default:
        return 'Соответствует каталогу и вашему запросу в рамках MVP.';
    }
  }
}

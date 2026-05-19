import 'package:flutter/material.dart';

import '../../cart_scope.dart';
import '../../models/product.dart';

/// М-01: карточка товара.
class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AspectRatio(
            aspectRatio: 4 / 3,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.image_outlined, size: 64, color: scheme.onPrimaryContainer),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Chip(label: Text(product.category)),
              if (product.preorder) const Chip(label: Text('Предзаказ')),
              if (!product.inStock) const Chip(label: Text('Нет в наличии')),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '${product.priceRub} ₽',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          Text(product.description, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () {
              cart.add(product);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('«${product.name}» добавлен в корзину')),
              );
            },
            icon: const Icon(Icons.add_shopping_cart_rounded),
            label: const Text('В корзину'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Избранное — при согласовании в брифе')),
              );
            },
            icon: const Icon(Icons.favorite_border),
            label: const Text('В избранное'),
          ),
        ],
      ),
    );
  }
}

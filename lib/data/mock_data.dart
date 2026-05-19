import '../models/order_summary.dart';
import '../models/product.dart';

final mockCategories = ['Все', 'Обжарка', 'В зёрнах', 'Молотый', 'Наборы'];

const mockProducts = <Product>[
  Product(
    id: 'p1',
    name: 'Эфиопия Иргачиф',
    category: 'Обжарка',
    priceRub: 890,
    description: 'Яркая кислинка, цитрус, чайное тело. Светлая обжарка.',
  ),
  Product(
    id: 'p2',
    name: 'Бразилия Сантос',
    category: 'В зёрнах',
    priceRub: 650,
    description: 'Орех, карамель, мягкое тело. Универсал для эспрессо и фильтра.',
  ),
  Product(
    id: 'p3',
    name: 'Колумбия Супремо',
    category: 'Молотый',
    priceRub: 720,
    description: 'Красные ягоды, шоколадная сладость. Средняя обжарка.',
  ),
  Product(
    id: 'p4',
    name: 'Набор «Дегустация»',
    category: 'Наборы',
    priceRub: 2100,
    description: 'Три пачки по 200 г — разные регионы. Подарочная упаковка.',
    preorder: true,
  ),
];

const mockOrders = <OrderSummary>[
  OrderSummary(id: 'K-1042', dateLabel: '12 мая 2026', statusLabel: 'Доставляется', totalRub: 1560),
  OrderSummary(id: 'K-1038', dateLabel: '3 мая 2026', statusLabel: 'Выполнен', totalRub: 890),
];

/// Имитация ответа ИИ: 2–4 позиции из каталога.
List<Product> mockAiPicks() => mockProducts.take(3).toList();

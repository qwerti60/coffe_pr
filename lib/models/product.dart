class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.priceRub,
    required this.description,
    this.inStock = true,
    this.preorder = false,
  });

  final String id;
  final String name;
  final String category;
  final int priceRub;
  final String description;
  final bool inStock;
  final bool preorder;
}

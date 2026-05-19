class OrderSummary {
  const OrderSummary({
    required this.id,
    required this.dateLabel,
    required this.statusLabel,
    required this.totalRub,
  });

  final String id;
  final String dateLabel;
  final String statusLabel;
  final int totalRub;
}

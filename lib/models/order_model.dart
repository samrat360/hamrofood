enum OrderStatus {
  pending,
  preparing,
  ready,
}

class OrderItem {
  final int quantity;
  final String name;
  final bool isCompleted;

  OrderItem({required this.quantity, required this.name, this.isCompleted = false});
}

class OrderModel {
  final String id;
  final String tableId;
  final OrderStatus status;
  final double totalAmount;
  final String timeAgo;
  final List<OrderItem> items;
  final String? statusMessage;
  final bool isDelayed;

  OrderModel({
    required this.id,
    required this.tableId,
    required this.status,
    required this.totalAmount,
    required this.timeAgo,
    required this.items,
    this.statusMessage,
    this.isDelayed = false,
  });
}

enum TableStatus {
  clean,
  billRequested,
  cooking,
  eating,
  highDelay,
}

class TableModel {
  final String id;
  final String statusLabel;
  final TableStatus status;
  final String? timeLabel;
  final int activeItemsCount;
  final double totalAmount;
  final int guestCount;
  final String? timerText;
  final List<ActiveOrderItem> activeOrders;

  TableModel({
    required this.id,
    required this.statusLabel,
    required this.status,
    this.timeLabel,
    this.activeItemsCount = 0,
    this.totalAmount = 0.0,
    this.guestCount = 0,
    this.timerText,
    this.activeOrders = const [],
  });

  TableModel copyWith({
    String? id,
    String? statusLabel,
    TableStatus? status,
    String? timeLabel,
    int? activeItemsCount,
    double? totalAmount,
    int? guestCount,
    String? timerText,
    List<ActiveOrderItem>? activeOrders,
  }) {
    return TableModel(
      id: id ?? this.id,
      statusLabel: statusLabel ?? this.statusLabel,
      status: status ?? this.status,
      timeLabel: timeLabel ?? this.timeLabel,
      activeItemsCount: activeItemsCount ?? this.activeItemsCount,
      totalAmount: totalAmount ?? this.totalAmount,
      guestCount: guestCount ?? this.guestCount,
      timerText: timerText ?? this.timerText,
      activeOrders: activeOrders ?? this.activeOrders,
    );
  }
}

class ActiveOrderItem {
  final String name;
  final String status; // "Preparing", "Ready", "Served"
  final String instructions;
  final int quantity;

  ActiveOrderItem({
    required this.name,
    required this.status,
    required this.instructions,
    required this.quantity,
  });

  ActiveOrderItem copyWith({
    String? name,
    String? status,
    String? instructions,
    int? quantity,
  }) {
    return ActiveOrderItem(
      name: name ?? this.name,
      status: status ?? this.status,
      instructions: instructions ?? this.instructions,
      quantity: quantity ?? this.quantity,
    );
  }
}

import 'package:flutter/material.dart';
import '../models/table_model.dart';
import '../models/food_item.dart';
import '../models/order_model.dart';

class AppState extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _employeeCode = "WA-1024";
  String _pin = "";
  
  // Mock Orders
  final List<OrderModel> _orders = [
    OrderModel(
      id: "8821",
      tableId: "05",
      status: OrderStatus.preparing,
      totalAmount: 32.00,
      timeAgo: "14 min ago",
      items: [
        OrderItem(quantity: 2, name: "Momo Platter", isCompleted: true),
        OrderItem(quantity: 4, name: "Coke", isCompleted: true),
      ],
    ),
    OrderModel(
      id: "8835",
      tableId: "03",
      status: OrderStatus.ready,
      totalAmount: 18.50,
      timeAgo: "22 min ago",
      items: [
        OrderItem(quantity: 1, name: "Signature Burger", isCompleted: true),
      ],
    ),
    OrderModel(
      id: "8836",
      tableId: "08",
      status: OrderStatus.pending,
      totalAmount: 24.00,
      timeAgo: "2 min ago",
      statusMessage: "Awaiting Confirmation",
      isDelayed: true,
      items: [
        OrderItem(quantity: 1, name: "Thali Set"),
      ],
    ),
  ];

  List<OrderModel> get orders => _orders;

  bool get isLoggedIn => _isLoggedIn;
  String get employeeCode => _employeeCode;
  String get pin => _pin;

  void updateEmployeeCode(String val) {
    _employeeCode = val;
    notifyListeners();
  }

  void appendPin(String digit) {
    if (_pin.length < 4) {
      _pin += digit;
      notifyListeners();
    }
  }

  void backspacePin() {
    if (_pin.isNotEmpty) {
      _pin = _pin.substring(0, _pin.length - 1);
      notifyListeners();
    }
  }

  void clearPin() {
    _pin = "";
    notifyListeners();
  }

  bool signIn() {
    if (_pin.length == 4) {
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    _pin = "";
    notifyListeners();
  }

  // Active Tables list matching mockups
  List<TableModel> _tables = [
    TableModel(
      id: "08",
      statusLabel: "24m ago",
      status: TableStatus.highDelay,
      timeLabel: "24m ago",
      activeItemsCount: 4,
      totalAmount: 142.50,
      guestCount: 4,
      timerText: "24:15",
      activeOrders: [
        ActiveOrderItem(name: "Momo Platter (12 pcs)", status: "Preparing", instructions: "No cilantro", quantity: 2),
        ActiveOrderItem(name: "Chicken Thali Set", status: "Ready", instructions: "Standard spice", quantity: 1),
        ActiveOrderItem(name: "Iced Tea", status: "Served", instructions: "Extra ice", quantity: 4),
      ],
    ),
    TableModel(
      id: "01",
      statusLabel: "Clean",
      status: TableStatus.clean,
      timeLabel: null,
      activeItemsCount: 0,
      totalAmount: 0.0,
      guestCount: 0,
      activeOrders: [],
    ),
    TableModel(
      id: "12",
      statusLabel: "Bill Requested",
      status: TableStatus.billRequested,
      timeLabel: null,
      activeItemsCount: 3,
      totalAmount: 89.00,
      guestCount: 4,
      timerText: "24:15",
      activeOrders: [
        ActiveOrderItem(name: "Momo Platter (12 pcs)", status: "Preparing", instructions: "No cilantro", quantity: 2),
        ActiveOrderItem(name: "Chicken Thali Set", status: "Ready", instructions: "Standard spice", quantity: 1),
        ActiveOrderItem(name: "Iced Tea", status: "Served", instructions: "Extra ice", quantity: 4),
      ],
    ),
    TableModel(
      id: "05",
      statusLabel: "Eating",
      status: TableStatus.eating,
      timeLabel: "12m ago",
      activeItemsCount: 2,
      totalAmount: 56.20,
      guestCount: 2,
      activeOrders: [
        ActiveOrderItem(name: "Chicken Sekuwa", status: "Served", instructions: "Medium spicy", quantity: 1),
        ActiveOrderItem(name: "Garlic Naan", status: "Served", instructions: "Butter on top", quantity: 2),
      ],
    ),
    TableModel(
      id: "03",
      statusLabel: "Just Sent",
      status: TableStatus.cooking,
      timeLabel: "Just Sent",
      activeItemsCount: 3,
      totalAmount: 210.45,
      guestCount: 3,
      activeOrders: [
        ActiveOrderItem(name: "Signature Wagyu Burger", status: "Preparing", instructions: "Well done", quantity: 3),
      ],
    ),
    TableModel(
      id: "02",
      statusLabel: "Clean",
      status: TableStatus.clean,
      timeLabel: null,
      activeItemsCount: 0,
      totalAmount: 0.0,
      guestCount: 0,
      activeOrders: [],
    ),
  ];

  List<TableModel> get tables => _tables;
  String _selectedTableId = "12";
  String get selectedTableId => _selectedTableId;
  
  TableModel get selectedTable => _tables.firstWhere((t) => t.id == _selectedTableId, orElse: () => _tables.first);

  void selectTable(String id) {
    _selectedTableId = id;
    notifyListeners();
  }

  void markOrderAsServed(String tableName, String orderName) {
    _tables = _tables.map((t) {
      if (t.id == tableName) {
        final updatedOrders = t.activeOrders.map((o) {
          if (o.name == orderName) {
            return o.copyWith(status: "Served");
          }
          return o;
        }).toList();
        return t.copyWith(activeOrders: updatedOrders);
      }
      return t;
    }).toList();
    notifyListeners();
  }

  void deliverTableUpdate(String tableId) {
    // Action when user clicks Deliver in kitchen updates
    _tables = _tables.map((t) {
      if (t.id == tableId) {
        final updatedOrders = t.activeOrders.map((o) {
          if (o.status == "Ready") {
            return o.copyWith(status: "Served");
          }
          return o;
        }).toList();
        return t.copyWith(activeOrders: updatedOrders);
      }
      return t;
    }).toList();
    notifyListeners();
  }

  // Food Items / Menu
  final List<FoodItem> menuItems = [
    FoodItem(
      id: "m1",
      name: "Summer Fresh Salad",
      price: 12.50,
      description: "Hand-picked organic greens with lemon-tahini dressing and roasted almonds.",
      imageUrl: "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&q=80&w=500",
      status: FoodStatus.available,
      category: "Appetizers",
    ),
    FoodItem(
      id: "m2",
      name: "Signature Wagyu Burger",
      price: 18.00,
      description: "Wagyu beef patty, aged cheddar, truffle aioli on a toasted brioche bun.",
      imageUrl: "https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&q=80&w=500",
      status: FoodStatus.bestSeller,
      category: "Mains",
    ),
    FoodItem(
      id: "m3",
      name: "Molten Lava Cake",
      price: 9.50,
      description: "Dark chocolate fondant with a warm core and vanilla bean gelato.",
      imageUrl: "https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&q=80&w=500",
      status: FoodStatus.outOfStock,
      category: "Desserts",
    ),
    FoodItem(
      id: "m4",
      name: "Citrus Mint Cooler",
      price: 6.50,
      description: "Freshly squeezed lime, crushed mint, soda, and agave nectar syrup.",
      imageUrl: "https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?auto=format&fit=crop&q=80&w=500",
      status: FoodStatus.available,
      category: "Drinks",
    ),
  ];

  // Cart
  List<FoodItem> _cart = [];
  List<FoodItem> get cart => _cart;

  void addToCart(FoodItem item) {
    if (item.status != FoodStatus.outOfStock) {
      _cart.add(item);
      notifyListeners();
    }
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  void sendToKitchen() {
    if (_cart.isNotEmpty) {
      // Create new orders from cart
      final List<ActiveOrderItem> newItems = [];
      for (var item in _cart) {
        newItems.add(ActiveOrderItem(
          name: item.name,
          status: "Preparing",
          instructions: "Standard",
          quantity: 1,
        ));
      }
      
      // Update selected table
      _tables = _tables.map((t) {
        if (t.id == _selectedTableId) {
          final double newTotal = t.totalAmount + _cart.fold(0, (sum, item) => sum + item.price);
          final updatedOrders = [...t.activeOrders, ...newItems];
          return t.copyWith(
            status: TableStatus.cooking,
            statusLabel: "Just Sent",
            activeOrders: updatedOrders,
            totalAmount: newTotal,
            activeItemsCount: updatedOrders.length,
          );
        }
        return t;
      }).toList();

      _cart.clear();
      notifyListeners();
    }
  }
}

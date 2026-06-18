import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../models/order_model.dart';

class OrdersScreen extends StatefulWidget {
  final AppState state;

  const OrdersScreen({
    super.key,
    required this.state,
  });

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final TextEditingController _searchController = TextEditingController();

  // Design colors from the image
  static const Color _bgDark = Color(0xFF1A1A1A);
  static const Color _surfaceWhite = Color(0xFFFFFDFB);
  static const Color _orange = Color(0xFFFF6B00);
  static const Color _orangeLight = Color(0xFFFFF0E6);
  static const Color _textDark = Color(0xFF1A1A1A);
  static const Color _textMid = Color(0xFF6B6B6B);
  static const Color _textLight = Color(0xFFAAAAAA);
  
  static const Color _green = Color(0xFF00B050);
  static const Color _greenLight = Color(0xFFE5F7ED);
  static const Color _yellow = Color(0xFFF6A623);
  static const Color _yellowLight = Color(0xFFFDF4E5);
  static const Color _red = Color(0xFFE53935);
  static const Color _cardBorder = Color(0xFFEEEEEE);
  static const Color _itemBg = Color(0xFFF5F6F8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      body: SafeArea(
        bottom: false,
        child: Container(
          decoration: const BoxDecoration(
            color: _surfaceWhite,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Stack(
            children: [
              // Subtle gradient background at the top
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 200,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        _orange.withOpacity(0.05),
                        Colors.transparent,
                      ],
                    ),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                  ),
                ),
              ),
              Column(
                children: [
                  _buildAppBar(),
                  _buildSearchBar(),
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                      itemCount: widget.state.orders.length,
                      itemBuilder: (context, index) {
                        return _buildOrderCard(widget.state.orders[index]);
                      },
                    ),
                  ),
                ],
              ),
              // Floating Action Button & Bottom Nav
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 20.0, bottom: 16.0),
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: _orange,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: _orange.withOpacity(0.4),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: FloatingActionButton(
                          onPressed: () {},
                          backgroundColor: Colors.transparent,
                          elevation: 0,
                          child: const Icon(Icons.add, color: Colors.white, size: 28),
                        ),
                      ),
                    ),
                    _buildBottomNav(context),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "LIVE",
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: _orange,
                  letterSpacing: 1.2,
                ),
              ),
              SizedBox(height: 4),
              Text(
                "Active Orders",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: _textDark,
                ),
              ),
            ],
          ),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: _cardBorder, width: 1.5),
            ),
            child: const Icon(Icons.person_outline, color: _textMid, size: 22),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: _itemBg,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: _cardBorder, width: 1),
        ),
        child: TextField(
          controller: _searchController,
          style: const TextStyle(fontSize: 15, color: _textDark),
          decoration: const InputDecoration(
            hintText: "Search Order # or Table #",
            hintStyle: TextStyle(color: _textMid, fontSize: 14),
            prefixIcon: Icon(Icons.search, color: _textMid, size: 20),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    );
  }

  Widget _buildOrderCard(OrderModel order) {
    switch (order.status) {
      case OrderStatus.preparing:
        return _buildPreparingCard(order);
      case OrderStatus.ready:
        return _buildReadyCard(order);
      case OrderStatus.pending:
        return _buildPendingCard(order);
    }
  }

  Widget _buildPreparingCard(OrderModel order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _cardBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Text(
                    "Table ${order.tableId}",
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _textDark),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: _orangeLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      "PREPARING",
                      style: TextStyle(color: _orange, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                    ),
                  ),
                ],
              ),
              Text(
                "\$${order.totalAmount.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: _orange),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Text(
                "Order #${order.id}",
                style: const TextStyle(fontSize: 12, color: _textMid),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 6),
                child: Text("•", style: TextStyle(color: _textLight)),
              ),
              const Icon(Icons.access_time, size: 12, color: _textMid),
              const SizedBox(width: 4),
              Text(
                order.timeAgo,
                style: const TextStyle(fontSize: 12, color: _textMid),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...order.items.map((item) => _buildOrderItemRow(item, false)),
          const SizedBox(height: 24),
          _buildProgressIndicator(3), // Preparing stage
        ],
      ),
    );
  }

  Widget _buildReadyCard(OrderModel order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _green, width: 1.5), // Green border for Ready
        boxShadow: [
          BoxShadow(
            color: _green.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Table ${order.tableId}",
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _textDark),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: _greenLight,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "READY",
                            style: TextStyle(color: _green, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "\$${order.totalAmount.toStringAsFixed(2)}",
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: _orange),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      "Order #${order.id}",
                      style: const TextStyle(fontSize: 12, color: _textMid),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6),
                      child: Text("•", style: TextStyle(color: _textLight)),
                    ),
                    const Icon(Icons.access_time, size: 12, color: _textMid),
                    const SizedBox(width: 4),
                    Text(
                      order.timeAgo,
                      style: const TextStyle(fontSize: 12, color: _textMid),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ...order.items.map((item) => _buildOrderItemRow(item, true)),
                const SizedBox(height: 24),
                _buildProgressIndicator(4), // Ready stage
              ],
            ),
          ),
          // Big orange button at bottom
          Container(
            height: 54,
            decoration: const BoxDecoration(
              color: _orange,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {},
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(22)),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle_outline, color: Colors.white, size: 20),
                    SizedBox(width: 8),
                    Text(
                      "Mark Served",
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPendingCard(OrderModel order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _cardBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Text(
                    "Table ${order.tableId}",
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _textDark),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: _yellowLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      "PENDING",
                      style: TextStyle(color: _yellow, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                    ),
                  ),
                ],
              ),
              Text(
                "\$${order.totalAmount.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: _orange),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Text(
                "Order #${order.id}",
                style: const TextStyle(fontSize: 12, color: _textMid),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 6),
                child: Text("•", style: TextStyle(color: _textLight)),
              ),
              const Icon(Icons.access_time, size: 12, color: _textMid),
              const SizedBox(width: 4),
              Text(
                order.timeAgo,
                style: const TextStyle(fontSize: 12, color: _textMid),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...order.items.map((item) => _buildOrderItemRow(item, false)),
          const SizedBox(height: 12),
          // Awaiting confirmation text
          const Text(
            "Awaiting Confirmation · 2 min ago",
            style: TextStyle(color: _red, fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItemRow(OrderItem item, bool isReady) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: _itemBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _cardBorder, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                "${item.quantity}×",
                style: const TextStyle(fontWeight: FontWeight.bold, color: _orange, fontSize: 14),
              ),
              const SizedBox(width: 12),
              Text(item.name, style: const TextStyle(color: _textDark, fontSize: 14)),
            ],
          ),
          Icon(
            isReady ? Icons.check_circle_outline : Icons.circle_outlined,
            color: isReady ? _green : _textLight,
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator(int activeStep) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildStepNode(1, activeStep),
        _buildStepLine(1, activeStep),
        _buildStepNode(2, activeStep),
        _buildStepLine(2, activeStep),
        _buildStepNode(3, activeStep),
        _buildStepLine(3, activeStep),
        _buildStepNode(4, activeStep),
      ],
    );
  }

  Widget _buildStepNode(int step, int activeStep) {
    bool isCompleted = step < activeStep;
    bool isActive = step == activeStep;

    if (isCompleted) {
      return Container(
        width: 22,
        height: 22,
        decoration: const BoxDecoration(
          color: _green,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.check, color: Colors.white, size: 14),
      );
    } else if (isActive) {
      return Container(
        width: 22,
        height: 22,
        decoration: const BoxDecoration(
          color: _orange,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text(
            step.toString(),
            style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ),
      );
    } else {
      return Container(
        width: 22,
        height: 22,
        decoration: const BoxDecoration(
          color: Color(0xFFE0E0E0),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text(
            step.toString(),
            style: const TextStyle(color: _textMid, fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ),
      );
    }
  }

  Widget _buildStepLine(int step, int activeStep) {
    bool isCompleted = step < activeStep;
    return Container(
      width: 40,
      height: 2,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      color: isCompleted ? _green : const Color(0xFFE0E0E0),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.grid_view_outlined, "Dashboard", 0, context),
            _buildNavItem(Icons.restaurant, "Tables", 1, context),
            _buildNavItem(Icons.receipt_long, "Orders", 2, context, isSelected: true),
            _buildNavItem(Icons.menu_book_outlined, "Menu", 3, context),
            _buildNavItem(Icons.notifications_none, "Alerts", 4, context),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index, BuildContext context, {bool isSelected = false}) {
    return GestureDetector(
      onTap: () {
        if (index == 0) {
          Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
        } else if (index == 3) {
          Navigator.pushNamed(context, '/menu');
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isSelected ? _orange : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: isSelected ? Colors.white : _textMid,
              size: 22,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected ? _textDark : _textMid,
            ),
          ),
        ],
      ),
    );
  }
}

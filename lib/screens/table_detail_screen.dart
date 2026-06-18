import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../models/table_model.dart';

class TableDetailScreen extends StatelessWidget {
  final AppState state;
  final VoidCallback onBack;
  final VoidCallback onAddOrder;

  const TableDetailScreen({
    super.key,
    required this.state,
    required this.onBack,
    required this.onAddOrder,
  });

  // Design colors from the image
  static const Color _bgDark = Color(0xFF1A1A1A);
  static const Color _surfaceWhite = Color(0xFFFFFDFB);
  static const Color _orange = Color(0xFFFF6B00);
  static const Color _orangeLight = Color(0xFFFFF0E6);
  static const Color _textDark = Color(0xFF1A1A1A);
  static const Color _textMid = Color(0xFF6B6B6B);
  
  static const Color _cardBorder = Color(0xFFEEEEEE);
  static const Color _itemBg = Color(0xFFF5F6F8);
  
  static const Color _green = Color(0xFF00B050);
  static const Color _greenLight = Color(0xFFE5F7ED);
  static const Color _yellow = Color(0xFFF6A623);
  static const Color _greyBadgeBg = Color(0xFFE5E7EB);
  static const Color _greyBadgeText = Color(0xFF374151);

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, child) {
        final table = state.selectedTable;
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
                    height: 250,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            _orange.withOpacity(0.08),
                            Colors.transparent,
                          ],
                        ),
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      _buildAppBar(context),
                      Expanded(
                        child: ListView(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 120), // Bottom padding for overlapping nav
                          children: [
                            _buildHeaderCard(table),
                            const SizedBox(height: 32),
                            _buildActiveOrdersHeader(table.activeOrders.length),
                            const SizedBox(height: 16),
                            ...table.activeOrders.map((order) => _buildOrderCard(order, table.id)),
                            const SizedBox(height: 24),
                            _buildBottomActions(context),
                          ],
                        ),
                      ),
                    ],
                  ),
                  // Floating Bottom Nav positioned at bottom
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: _buildBottomNav(context),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: onBack,
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: _cardBorder, width: 1.5),
                  ),
                  child: const Icon(Icons.arrow_back, color: _textMid, size: 22),
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "TABLE",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: _textMid,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "HamroFood · Table ${state.selectedTableId}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: _textDark,
                    ),
                  ),
                ],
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
            child: const Icon(Icons.refresh, color: _textMid, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderCard(TableModel table) {
    bool isHighDelay = table.status == TableStatus.highDelay;
    
    return Container(
      padding: const EdgeInsets.all(24),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Table ${table.id}",
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: _textDark,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.people_outline, size: 16, color: _textMid),
                      const SizedBox(width: 6),
                      Text(
                        "${table.guestCount} Guests",
                        style: const TextStyle(fontSize: 14, color: _textMid, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _orangeLight,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text(
                  "OCCUPIED",
                  style: TextStyle(color: _orange, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("SEATED", style: TextStyle(fontSize: 10, color: _textMid, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                  const SizedBox(height: 4),
                  Text(
                    table.timerText ?? "00:00",
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: _textDark),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text("BILL", style: TextStyle(fontSize: 10, color: _textMid, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                  const SizedBox(height: 4),
                  Text(
                    "Rs. ${table.totalAmount.toStringAsFixed(0)}",
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: _orange),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Progress bar
          Container(
            height: 6,
            width: double.infinity,
            decoration: BoxDecoration(
              color: _itemBg,
              borderRadius: BorderRadius.circular(3),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: 0.65, // Example progress
              child: Container(
                decoration: BoxDecoration(
                  color: _orange,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
          if (isHighDelay) ...[
            const SizedBox(height: 12),
            const Row(
              children: [
                Icon(Icons.access_time, size: 14, color: _yellow),
                SizedBox(width: 6),
                Text(
                  "Order pending > 15 mins",
                  style: TextStyle(fontSize: 12, color: _yellow, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ]
        ],
      ),
    );
  }

  Widget _buildActiveOrdersHeader(int count) {
    return Row(
      children: [
        const Text(
          "Active Orders",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: _textDark,
          ),
        ),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: const BoxDecoration(
            color: _orangeLight,
            shape: BoxShape.circle,
          ),
          child: Text(
            count.toString(),
            style: const TextStyle(color: _orange, fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  Widget _buildOrderCard(ActiveOrderItem order, String tableId) {
    Color badgeBg;
    Color badgeText;
    
    if (order.status == "Preparing") {
      badgeBg = _orangeLight;
      badgeText = _orange;
    } else if (order.status == "Ready") {
      badgeBg = _greenLight;
      badgeText = _green;
    } else { // Served
      badgeBg = _greyBadgeBg;
      badgeText = _greyBadgeText;
    }

    bool isReady = order.status == "Ready";

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _cardBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: _textDark,
                        ),
                      ),
                      if (order.instructions.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          order.instructions,
                          style: const TextStyle(
                            fontSize: 13,
                            color: _textMid,
                          ),
                        ),
                      ]
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: badgeBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        order.status,
                        style: TextStyle(color: badgeText, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Qty ${order.quantity}",
                      style: const TextStyle(
                        fontSize: 12,
                        color: _textMid,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (isReady) ...[
            Container(height: 2, color: _green),
            Material(
              color: _orange,
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(19)),
              child: InkWell(
                onTap: () {
                  state.markOrderAsServed(tableId, order.name);
                },
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(19)),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check_circle_outline, color: Colors.white, size: 18),
                      SizedBox(width: 8),
                      Text("Mark as Served", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                    ],
                  ),
                ),
              ),
            ),
          ],
          if (order.status == "Preparing")
            Container(
              height: 2,
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: 0.3,
                child: Container(color: _orange),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE5F0F9), // Light blue tint
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFD4E5F5), width: 1),
                ),
                alignment: Alignment.center,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.receipt_long_outlined, color: Color(0xFF3B82F6), size: 18), // Keeping icon for Request Bill style
                    SizedBox(width: 8),
                    Text("Request Bill", style: TextStyle(color: _textDark, fontWeight: FontWeight.w600, fontSize: 14)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: _orangeLight,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFFFE0CC), width: 1),
                ),
                alignment: Alignment.center,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.cleaning_services_outlined, color: _orange, size: 18),
                    SizedBox(width: 8),
                    Text("Clean Table", style: TextStyle(color: _textDark, fontWeight: FontWeight.w600, fontSize: 14)),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: onAddOrder,
            icon: const Icon(Icons.add, color: Colors.white, size: 20),
            label: const Text("Add Order", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(
              backgroundColor: _orange,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              padding: const EdgeInsets.symmetric(vertical: 16),
              elevation: 4,
              shadowColor: _orange.withOpacity(0.4),
            ),
          ),
        ),
      ],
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
            _buildNavItem(Icons.restaurant, "Tables", 1, context, isSelected: true),
            _buildNavItem(Icons.receipt_long_outlined, "Orders", 2, context),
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
        } else if (index == 2) {
          Navigator.pushNamed(context, '/orders');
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

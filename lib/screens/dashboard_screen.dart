import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../models/table_model.dart';

class DashboardScreen extends StatefulWidget {
  final AppState state;
  final VoidCallback onTableSelected;

  const DashboardScreen({
    super.key,
    required this.state,
    required this.onTableSelected,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedFilterIndex = 0;
  final List<String> _filters = ["All Tables (12)", "Available (4)", "Occupied (6)"];

  // Design colors from the image
  static const Color _bgDark = Color(0xFF1A1A1A);
  static const Color _orange = Color(0xFFE8603C);
  static const Color _surfaceWhite = Color(0xFFFFFBF9);
  static const Color _textDark = Color(0xFF1A1A1A);
  static const Color _textMid = Color(0xFF6B6B6B);
  static const Color _textLight = Color(0xFFAAAAAA);

  // Card tint colors
  static const Color _cardWarm = Color(0xFFFFF5F0);
  static const Color _cardGreen = Color(0xFFF0F8F0);
  static const Color _cardCyan = Color(0xFFF0F8FC);

  // Status badge colors
  static const Color _badgeOccupied = Color(0xFFE8603C);
  static const Color _badgeOccupiedBg = Color(0xFFFDECE7);
  static const Color _badgeClean = Color(0xFF22C55E);
  static const Color _badgeCleanBg = Color(0xFFDCFCE7);
  static const Color _badgeBill = Color(0xFF06B6D4);
  static const Color _badgeBillBg = Color(0xFFCBF3FA);
  static const Color _badgeEating = Color(0xFF22C55E);
  static const Color _badgeEatingBg = Color(0xFFDCFCE7);
  static const Color _badgeCooking = Color(0xFFE8603C);
  static const Color _badgeCookingBg = Color(0xFFFDECE7);

  // Bottom bar colors
  static const Color _barRed = Color(0xFFDC2626);
  static const Color _barBlue = Color(0xFF3B82F6);
  static const Color _barCyan = Color(0xFF06B6D4);
  static const Color _barDark = Color(0xFF374151);
  static const Color _barTeal = Color(0xFF0D9488);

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
              CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(child: _buildAppBar()),
                  SliverToBoxAdapter(child: _buildFilters()),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    sliver: _buildTableGrid(),
                  ),
                  SliverToBoxAdapter(child: _buildKitchenFeed()),
                  const SliverToBoxAdapter(child: SizedBox(height: 100)),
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
                    _buildBottomNav(),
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
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Row(
        children: [
          // Logo
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: _orange,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.local_fire_department, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "HamroFood",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _textDark),
                ),
                Text(
                  "Floor · Evening Shift",
                  style: TextStyle(fontSize: 11, color: _textMid),
                ),
              ],
            ),
          ),
          // Refresh icon
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFEEEEEE), width: 1),
            ),
            child: const Icon(Icons.refresh, color: _textDark, size: 18),
          ),
          const SizedBox(width: 8),
          // Notification bell with badge
          Stack(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFEEEEEE), width: 1),
                ),
                child: const Icon(Icons.notifications_outlined, color: _textDark, size: 18),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: _orange,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text("3", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
          // Avatar
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              color: _orange,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(_filters.length, (index) {
            final isSelected = _selectedFilterIndex == index;
            return Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: GestureDetector(
                onTap: () => setState(() => _selectedFilterIndex = index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? _orange : Colors.transparent,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: isSelected ? _orange : const Color(0xFFDDDDDD),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    _filters[index],
                    style: TextStyle(
                      color: isSelected ? Colors.white : _textMid,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildTableGrid() {
    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12.0,
        crossAxisSpacing: 12.0,
        childAspectRatio: 0.82,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          return _buildTableCard(widget.state.tables[index]);
        },
        childCount: widget.state.tables.length,
      ),
    );
  }

  Widget _buildTableCard(TableModel table) {
    final cardBg = _getCardBg(table.status);
    final barColor = _getBarColor(table.status);
    final badgeColor = _getBadgeColor(table.status);
    final badgeBgColor = _getBadgeBgColor(table.status);
    final badgeText = _getBadgeText(table);

    return GestureDetector(
      onTap: () {
        widget.state.selectTable(table.id);
        widget.onTableSelected();
      },
      child: Container(
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Top row: table number + badge
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          table.id,
                          style: const TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.w800,
                            color: _textDark,
                            height: 1.0,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: badgeBgColor,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            badgeText,
                            style: TextStyle(
                              color: badgeColor,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Bottom content
                    if (table.status == TableStatus.clean)
                      const Center(
                        child: Column(
                          children: [
                            Icon(Icons.add_circle_outline, color: _textLight, size: 30),
                            SizedBox(height: 4),
                            Text("Open Table", style: TextStyle(color: _textMid, fontSize: 12)),
                          ],
                        ),
                      )
                    else
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _getStatusLine(table),
                            style: const TextStyle(fontSize: 11, color: _textMid),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "\$${table.totalAmount.toStringAsFixed(2)}",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: _textDark,
                                ),
                              ),
                              if (table.timeLabel != null)
                                Text(
                                  table.timeLabel!,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: table.status == TableStatus.highDelay ? _barRed : _textLight,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
            // Bottom accent bar
            Container(
              height: 4,
              margin: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: barColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Color _getCardBg(TableStatus status) {
    switch (status) {
      case TableStatus.highDelay:
        return _cardWarm;
      case TableStatus.clean:
        return _cardGreen;
      case TableStatus.billRequested:
        return _cardCyan;
      case TableStatus.eating:
        return _cardGreen;
      case TableStatus.cooking:
        return _cardWarm;
    }
  }

  Color _getBarColor(TableStatus status) {
    switch (status) {
      case TableStatus.highDelay:
        return _barRed;
      case TableStatus.clean:
        return _barBlue;
      case TableStatus.billRequested:
        return _barCyan;
      case TableStatus.eating:
        return _barDark;
      case TableStatus.cooking:
        return _barTeal;
    }
  }

  Color _getBadgeColor(TableStatus status) {
    switch (status) {
      case TableStatus.highDelay:
        return _badgeOccupied;
      case TableStatus.clean:
        return _badgeClean;
      case TableStatus.billRequested:
        return _badgeBill;
      case TableStatus.eating:
        return _badgeEating;
      case TableStatus.cooking:
        return _badgeCooking;
    }
  }

  Color _getBadgeBgColor(TableStatus status) {
    switch (status) {
      case TableStatus.highDelay:
        return _badgeOccupiedBg;
      case TableStatus.clean:
        return _badgeCleanBg;
      case TableStatus.billRequested:
        return _badgeBillBg;
      case TableStatus.eating:
        return _badgeEatingBg;
      case TableStatus.cooking:
        return _badgeCookingBg;
    }
  }

  String _getBadgeText(TableModel table) {
    switch (table.status) {
      case TableStatus.highDelay:
        return "Occupied";
      case TableStatus.clean:
        return "Clean";
      case TableStatus.billRequested:
        return "Bill Requested";
      case TableStatus.eating:
        return "Eating";
      case TableStatus.cooking:
        return "Just Sent";
    }
  }

  String _getStatusLine(TableModel table) {
    if (table.status == TableStatus.highDelay) return "${table.activeItemsCount} items active";
    if (table.status == TableStatus.billRequested) return "Order Complete";
    if (table.status == TableStatus.eating) return "Eating";
    if (table.status == TableStatus.cooking) return "Cooking (${table.activeItemsCount})";
    return "";
  }

  Widget _buildKitchenFeed() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Kitchen Feed",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: _textDark,
            ),
          ),
          const SizedBox(height: 12),
          _buildFeedItem(
            icon: Icons.notifications_none,
            iconBg: _barTeal,
            title: "Table 05 - Order Ready",
            subtitle: "Chicken Sekuwa, Garlic Naan",
            action: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: _orange,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text("Deliver", style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 10),
          _buildFeedItem(
            icon: Icons.priority_high,
            iconBg: _barRed,
            title: "Table 08 - High Delay",
            subtitle: "Entree pending > 15 mins",
            action: const Icon(Icons.chevron_right, color: _textLight, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedItem({
    required IconData icon,
    required Color iconBg,
    required String title,
    required String subtitle,
    required Widget action,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF0F0F0), width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: _textDark)),
                const SizedBox(height: 2),
                Text(subtitle, style: const TextStyle(fontSize: 11, color: _textMid)),
              ],
            ),
          ),
          action,
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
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
            _buildNavItem(Icons.grid_view_outlined, "Dashboard", 0, isSelected: true),
            _buildNavItem(Icons.restaurant, "Tables", 1),
            _buildNavItem(Icons.receipt_long, "Orders", 2),
            _buildNavItem(Icons.menu_book_outlined, "Menu", 3),
            _buildNavItem(Icons.notifications_none, "Alerts", 4),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index, {bool isSelected = false}) {
    return GestureDetector(
      onTap: () {
        if (index == 3) {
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

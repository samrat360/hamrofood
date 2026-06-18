import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../models/food_item.dart';

class MenuScreen extends StatefulWidget {
  final AppState state;
  final VoidCallback onBack;

  const MenuScreen({
    super.key,
    required this.state,
    required this.onBack,
  });

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  int _selectedCategoryIndex = 0;
  final List<String> _categories = ["All", "Appetizers", "Mains", "Drinks", "Desserts"];
  final TextEditingController _searchController = TextEditingController();

  // Design colors matching Orders/Dashboard Screen
  static const Color _bgDark = Color(0xFF1A1A1A);
  static const Color _surfaceWhite = Color(0xFFFFFDFB);
  static const Color _orange = Color(0xFFFF6B00);
  static const Color _orangeLight = Color(0xFFFFF0E6);
  static const Color _textDark = Color(0xFF1A1A1A);
  static const Color _textMid = Color(0xFF6B6B6B);
  static const Color _textLight = Color(0xFFAAAAAA);
  
  static const Color _cardBorder = Color(0xFFEEEEEE);
  static const Color _itemBg = Color(0xFFF5F6F8);
  static const Color _green = Color(0xFF00B050);
  static const Color _greenLight = Color(0xFFE5F7ED);

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.state,
      builder: (context, child) {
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
                      _buildCategories(),
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 240), // Space for order panel + nav
                          itemCount: widget.state.menuItems.length,
                          itemBuilder: (context, index) {
                            return _buildMenuItem(widget.state.menuItems[index]);
                          },
                        ),
                      ),
                    ],
                  ),
                  // Current Order & Bottom Nav
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildCurrentOrder(),
                        _buildBottomNav(context),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: widget.onBack,
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: _cardBorder, width: 1.5),
                  ),
                  child: const Icon(Icons.arrow_back, color: _textDark, size: 22),
                ),
              ),
              const SizedBox(width: 16),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "MENU",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: _orange,
                      letterSpacing: 1.2,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Browse Items",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: _textDark,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: _greenLight,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _green.withOpacity(0.3), width: 1),
            ),
            child: Text(
              "Table ${widget.state.selectedTableId}",
              style: const TextStyle(
                color: _green,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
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
            hintText: "Search menu items...",
            hintStyle: TextStyle(color: _textMid, fontSize: 14),
            prefixIcon: Icon(Icons.search, color: _textMid, size: 20),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 6.0),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(_categories.length, (index) {
            final isSelected = _selectedCategoryIndex == index;
            return Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: GestureDetector(
                onTap: () => setState(() => _selectedCategoryIndex = index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? _orange : Colors.transparent,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: isSelected ? _orange : _cardBorder,
                      width: 1,
                    ),
                  ),
                  child: Text(
                    _categories[index],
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

  Widget _buildMenuItem(FoodItem item) {
    bool isOutOfStock = item.status == FoodStatus.outOfStock;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                child: ColorFiltered(
                  colorFilter: isOutOfStock
                      ? const ColorFilter.matrix(<double>[
                          0.2126, 0.7152, 0.0722, 0, 0,
                          0.2126, 0.7152, 0.0722, 0, 0,
                          0.2126, 0.7152, 0.0722, 0, 0,
                          0,      0,      0,      1, 0,
                        ])
                      : const ColorFilter.mode(Colors.transparent, BlendMode.multiply),
                  child: Image.network(
                    item.imageUrl,
                    height: 140,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 140,
                        color: _itemBg,
                        child: const Icon(Icons.restaurant, color: _textLight),
                      );
                    },
                  ),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: _buildBadge(item.status),
              ),
              if (isOutOfStock)
                Positioned.fill(
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        "Out of Stock",
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        item.name,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isOutOfStock ? _textLight : _textDark,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: isOutOfStock ? _itemBg : _orangeLight,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        "\$${item.price.toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isOutOfStock ? _textLight : _orange,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  item.description,
                  style: const TextStyle(fontSize: 13, color: _textMid, height: 1.4),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: isOutOfStock ? null : () => widget.state.addToCart(item),
                    icon: Icon(
                      isOutOfStock ? Icons.block : Icons.add_circle_outline,
                      color: isOutOfStock ? _textLight : Colors.white,
                      size: 20,
                    ),
                    label: Text(
                      isOutOfStock ? "Unavailable" : "Add to Order",
                      style: TextStyle(
                        color: isOutOfStock ? _textLight : Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isOutOfStock ? _itemBg : _orange,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(FoodStatus status) {
    if (status == FoodStatus.outOfStock) return const SizedBox();

    Color bgColor = status == FoodStatus.available ? Colors.white : _orangeLight;
    Color textColor = status == FoodStatus.available ? _green : _orange;
    String text = status == FoodStatus.available ? "Available" : "Best Seller";

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor.withOpacity(0.95),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.5), width: 1),
      ),
      child: Text(
        text,
        style: TextStyle(color: textColor, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5),
      ),
    );
  }

  Widget _buildCurrentOrder() {
    final cart = widget.state.cart;
    final total = cart.fold(0.0, (sum, item) => sum + item.price);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _cardBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 24,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: _orange,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "${cart.length}",
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    "Current Order",
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: _textDark),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text("Total Amount", style: TextStyle(fontSize: 10, color: _textMid, fontWeight: FontWeight.w600)),
                  Text(
                    "\$${total.toStringAsFixed(2)}",
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: _orange),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (cart.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: Text("Your cart is empty", style: TextStyle(color: _textLight, fontSize: 14)),
            )
          else ...[
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      widget.state.clearCart();
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: _cardBorder),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text("Clear All", style: TextStyle(color: _textDark, fontSize: 13, fontWeight: FontWeight.w600)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: _cardBorder),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text("Special Notes", style: TextStyle(color: _textDark, fontSize: 13, fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  widget.state.sendToKitchen();
                  widget.onBack();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _orange,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text("Send to Kitchen", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
              ),
            ),
          ],
        ],
      ),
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
            _buildNavItem(Icons.receipt_long_outlined, "Orders", 2, context),
            _buildNavItem(Icons.menu_book, "Menu", 3, context, isSelected: true),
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

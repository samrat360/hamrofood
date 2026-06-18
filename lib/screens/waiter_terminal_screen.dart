import 'package:flutter/material.dart';
import '../state/app_state.dart';

class WaiterTerminalScreen extends StatefulWidget {
  final AppState state;
  final VoidCallback onLoginSuccess;

  const WaiterTerminalScreen({
    super.key,
    required this.state,
    required this.onLoginSuccess,
  });

  @override
  State<WaiterTerminalScreen> createState() => _WaiterTerminalScreenState();
}

class _WaiterTerminalScreenState extends State<WaiterTerminalScreen> {
  final TextEditingController _codeController = TextEditingController();

  // Design colors from the image
  static const Color _bgStart = Color(0xFFFDE8DF);
  static const Color _bgEnd = Color(0xFFFFF3EE);
  static const Color _orange = Color(0xFFE8603C);
  static const Color _keyBg = Color(0xFFEEEEF2);
  static const Color _clearKeyBg = Color(0xFFFDD5CB);
  static const Color _signInStart = Color(0xFFF4977A);
  static const Color _signInEnd = Color(0xFFF0825E);
  static const Color _textDark = Color(0xFF1A1A1A);
  static const Color _textMid = Color(0xFF6B6B6B);
  static const Color _textLight = Color(0xFFAAAAAA);
  static const Color _cardBg = Color(0xFFFFFFFF);
  static const Color _inputBg = Color(0xFFF5F5F7);
  static const Color _onlineGreen = Color(0xFF22C55E);

  @override
  void initState() {
    super.initState();
    _codeController.text = widget.state.employeeCode;
  }

  void _onKeyPress(String val) {
    if (val == 'x') {
      widget.state.clearPin();
    } else if (val == 'back') {
      widget.state.backspacePin();
    } else {
      widget.state.appendPin(val);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [_bgStart, _bgEnd],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: isTablet ? 420 : double.infinity),
                child: Column(
                  children: [
                    _buildTopBar(),
                    const SizedBox(height: 28),
                    _buildHeroText(),
                    const SizedBox(height: 24),
                    _buildMainCard(),
                    const SizedBox(height: 20),
                    _buildSignInButton(),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: _orange,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.restaurant_menu, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "HamroFood",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: _textDark,
                  ),
                ),
                Text(
                  "Floor Operating System",
                  style: TextStyle(fontSize: 11, color: _textMid),
                ),
              ],
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _onlineGreen.withOpacity(0.3), width: 1),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.circle, color: _onlineGreen, size: 8),
              SizedBox(width: 5),
              Text(
                "ONLINE",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: _onlineGreen,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeroText() {
    return const Column(
      children: [
        Text(
          "WAITER TERMINAL",
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: _orange,
            letterSpacing: 2.0,
          ),
        ),
        SizedBox(height: 8),
        Text(
          "Start your shift",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: _textDark,
            height: 1.1,
          ),
        ),
        SizedBox(height: 8),
        Text(
          "Enter your employee code and 4-digit PIN.",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            color: _textMid,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildMainCard() {
    return ListenableBuilder(
      listenable: widget.state,
      builder: (context, _) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: _cardBg,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Employee Code Section
              const Text(
                "EMPLOYEE CODE",
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: _textLight,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: _inputBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                      decoration: BoxDecoration(
                        color: _orange,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Icon(Icons.badge_outlined, color: Colors.white, size: 14),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _codeController,
                        onChanged: (v) => widget.state.updateEmployeeCode(v),
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          color: _textDark,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    const Text(
                      "Verified",
                      style: TextStyle(
                        fontSize: 12,
                        color: _onlineGreen,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Security PIN Section
              const Center(
                child: Text(
                  "SECURITY PIN",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: _textLight,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(4, (index) {
                    bool isFilled = widget.state.pin.length > index;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isFilled ? _orange : Colors.transparent,
                        border: Border.all(
                          color: isFilled ? _orange : const Color(0xFFCCCCCC),
                          width: 1.5,
                        ),
                        boxShadow: isFilled
                            ? [BoxShadow(color: _orange.withOpacity(0.3), blurRadius: 6, offset: const Offset(0, 2))]
                            : [],
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 24),

              // Keypad
              _buildKeypad(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildKeypad() {
    final List<List<String>> keys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['x', '0', 'back'],
    ];

    return Column(
      children: keys.map((row) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: row.map((key) {
              bool isClear = key == 'x';
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Material(
                    color: isClear ? _clearKeyBg : _keyBg,
                    borderRadius: BorderRadius.circular(16),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => _onKeyPress(key),
                      child: Container(
                        height: 68,
                        alignment: Alignment.center,
                        child: _buildKeyWidget(key),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildKeyWidget(String key) {
    if (key == 'x') {
      return const Text(
        "×",
        style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w300,
          color: _orange,
        ),
      );
    } else if (key == 'back') {
      return const Icon(Icons.backspace_outlined, color: _textMid, size: 22);
    } else {
      return Text(
        key,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w500,
          color: _textDark,
        ),
      );
    }
  }

  Widget _buildSignInButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [_signInStart, _signInEnd],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: _signInEnd.withOpacity(0.35),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            if (widget.state.signIn()) {
              widget.onLoginSuccess();
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Please enter a 4-digit PIN')),
              );
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Sign In to Shift",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 8),
              Text(
                "→",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

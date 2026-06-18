import 'package:flutter/material.dart';
import 'theme/colors.dart';
import 'state/app_state.dart';
import 'screens/waiter_terminal_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/table_detail_screen.dart';
import 'screens/tables_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/orders_screen.dart';

void main() {
  runApp(const HamroFoodApp());
}

class HamroFoodApp extends StatefulWidget {
  const HamroFoodApp({super.key});

  @override
  State<HamroFoodApp> createState() => _HamroFoodAppState();
}

class _HamroFoodAppState extends State<HamroFoodApp> {
  final AppState _appState = AppState();

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HamroFood Terminal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.backgroundPeach,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryBurgundy,
          primary: AppColors.primaryBurgundy,
          background: AppColors.backgroundPeach,
          surface: Colors.white,
        ),
        fontFamily: 'Inter', // Assuming Inter or similar sans-serif for main text
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: AppColors.textDark),
        ),
      ),
      home: _buildHome(),
    );
  }

  Widget _buildHome() {
    return ListenableBuilder(
      listenable: _appState,
      builder: (context, child) {
        if (!_appState.isLoggedIn) {
          return WaiterTerminalScreen(
            state: _appState,
            onLoginSuccess: () {
              // State handles login
            },
          );
        }
        return const MainNavigator();
      },
    );
  }
}

class MainNavigator extends StatefulWidget {
  const MainNavigator({super.key});

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    final appState = context.findAncestorStateOfType<_HamroFoodAppState>()!._appState;

    return Navigator(
      key: _navigatorKey,
      onGenerateRoute: (settings) {
        Widget page;
        if (settings.name == '/menu') {
          page = MenuScreen(
            state: appState,
            onBack: () => _navigatorKey.currentState!.pop(),
          );
        } else if (settings.name == '/orders') {
          page = OrdersScreen(
            state: appState,
          );
        } else if (settings.name == '/table_detail') {
          page = TableDetailScreen(
            state: appState,
            onBack: () => _navigatorKey.currentState!.pop(),
            onAddOrder: () => _navigatorKey.currentState!.pushNamed('/menu'),
          );
        } else {
          page = DashboardScreen(
            state: appState,
            onTableSelected: () => _navigatorKey.currentState!.pushNamed('/table_detail'),
          );
        }

        return MaterialPageRoute(builder: (context) => page, settings: settings);
      },
    );
  }
}

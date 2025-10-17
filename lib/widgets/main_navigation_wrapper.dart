import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'main_bottom_navigation_bar.dart';
import '../core/themes/app_theme.dart';
import '../core/constants/app_constants.dart';
import '../views/home/home_screen.dart';
import '../views/menu/menu_screen.dart';
import '../views/cart/cart_screen.dart';
import '../views/profile/profile_screen.dart';
import '../providers/providers.dart';

class MainNavigationWrapper extends ConsumerStatefulWidget {
  const MainNavigationWrapper({super.key});

  @override
  ConsumerState<MainNavigationWrapper> createState() => _MainNavigationWrapperState();
}

class _MainNavigationWrapperState extends ConsumerState<MainNavigationWrapper> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // Prevent back navigation from closing app
      child: Scaffold(
        backgroundColor: AppColors.surface,
        appBar: _buildAppBar(),
        body: _buildBody(),
        bottomNavigationBar: MainBottomNavigationBar(
          currentIndex: _currentIndex,
          onTabTapped: _onTabTapped,
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    switch (_currentIndex) {
      case 0:
        // Home screen with custom app bar
        return AppBar(
          backgroundColor: AppColors.surface,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: Consumer(
            builder: (context, ref, child) {
              final user = ref.watch(currentUserProvider);
              final cartItemsCount = ref.watch(cartItemsCountProvider);
              return _buildHomeAppBarContent(ref, user, cartItemsCount);
            },
          ),
        );
      case 1:
      case 2:
      case 3:
        // Simple app bar for other screens
        return AppBar(
          backgroundColor: AppColors.surface,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: Text(
            _getAppBarTitle(),
            style: const TextStyle(
              color: Color(0xFF4B2E05),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        );
      default:
        return AppBar(
          backgroundColor: AppColors.surface,
          elevation: 0,
          automaticallyImplyLeading: false,
        );
    }
  }

  Widget _buildHomeAppBarContent(WidgetRef ref, user, cartItemsCount) {
    // Get greeting based on time of day
    DateTime now = DateTime.now();
    int hour = now.hour;
    String greeting;
    if (hour < 12) {
      greeting = 'Good morning';
    } else if (hour < 17) {
      greeting = 'Good afternoon';
    } else {
      greeting = 'Good evening';
    }

    return Row(
      children: [
        // Left side - greeting
        Expanded(
          child: Text(
            '$greeting, ${user?.name ?? "User"}',
            style: const TextStyle(
              color: Color(0xFF4B2E05),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        // Right side - cart icon
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: Stack(
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    _currentIndex = 2; // Switch to cart tab
                  });
                },
                icon: const Icon(Icons.shopping_cart_outlined),
                iconSize: 24,
                color: const Color(0xFF6F4E37),
              ),
              if (cartItemsCount != null && cartItemsCount > 0)
                Positioned(
                  right: 0,
                  top: -2,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6F4E37),
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      cartItemsCount > 99 ? '99+' : '$cartItemsCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return const HomeScreen(fromBottomNav: true);
      case 1:
        return const MenuScreen(fromBottomNav: true);
      case 2:
        return const CartScreen(fromBottomNav: true);
      case 3:
        return const ProfileScreen(fromBottomNav: true);
      default:
        return const HomeScreen(fromBottomNav: true);
    }
  }

  String _getAppBarTitle() {
    switch (_currentIndex) {
      case 1:
        return 'Menu';
      case 2:
        return 'Cart';
      case 3:
        return 'Profile';
      default:
        return 'Brew Cafe';
    }
  }

  void _onTabTapped(int index) {
    if (index == _currentIndex) return;

    setState(() {
      _currentIndex = index;
    });
  }
}
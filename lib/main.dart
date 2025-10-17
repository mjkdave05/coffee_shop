import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/themes/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'widgets/main_navigation_wrapper.dart';
import 'views/splash/splash_screen.dart';
import 'views/home/home_screen.dart';
import 'views/menu/menu_screen.dart';
import 'views/cart/cart_screen.dart';
import 'views/profile/profile_screen.dart';
import 'views/product_details/product_details_screen.dart';
import 'views/checkout/checkout_screen.dart';
import 'views/profile/orders_screen.dart';
import 'views/profile/favorites_screen.dart';
import 'views/profile/addresses_screen.dart';
import 'views/profile/payment_methods_screen.dart';
import 'views/profile/notifications_screen.dart';
import 'views/profile/help_support_screen.dart';

void main() {
  runApp(const ProviderScope(child: CoffeeShopApp()));
}

class CoffeeShopApp extends StatelessWidget {
  const CoffeeShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Brew Cafe',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(), // Splash screen first
        '/app': (context) => const MainNavigationWrapper(), // Main app entry point
        AppConstants.homeRoute: (context) => const HomeScreen(),
        AppConstants.menuRoute: (context) => const MenuScreen(),
        AppConstants.cartRoute: (context) => const CartScreen(),
        AppConstants.profileRoute: (context) => const ProfileScreen(),
        AppConstants.productDetailsRoute: (context) {
          final arguments = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
          final coffeeId = arguments['id'] as String;
          return ProductDetailsScreen(coffeeId: coffeeId);
        },
        '/checkout': (context) => const CheckoutScreen(),
        '/orders': (context) => const OrdersScreen(),
        '/favorites': (context) => const FavoritesScreen(),
        '/addresses': (context) => const AddressesScreen(),
        '/payment-methods': (context) => const PaymentMethodsScreen(),
        '/notifications': (context) => const NotificationsScreen(),
        '/help-support': (context) => const HelpSupportScreen(),
      },
    );
  }
}

// 
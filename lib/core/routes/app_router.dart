import 'package:flutter/material.dart';
import 'package:coffee_shop/views/views.dart';
import '../../models/models.dart';
import '../../core/constants/app_constants.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppConstants.splashRoute:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const SplashScreen(),
        );
      case AppConstants.homeRoute:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const HomeScreen(),
        );
      case AppConstants.menuRoute:
        final categoryParam = settings.arguments as String?;
        final filterParam = settings.arguments as String?;
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => MenuScreen(
            initialCategory: categoryParam != null ? CoffeeCategory.values.firstWhere(
              (c) => c.name == categoryParam,
              orElse: () => CoffeeCategory.espresso,
            ) : null,
            initialFilter: filterParam,
          ),
        );
      case AppConstants.productDetailsRoute:
        final args = settings.arguments as Map<String, dynamic>?;
        final coffeeId = args?['id'] as String;
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => ProductDetailsScreen(coffeeId: coffeeId),
        );
      case AppConstants.cartRoute:
        final args = settings.arguments as Map<String, dynamic>?;
        final fromBottomNav = args?['fromBottomNav'] == true;
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => CartScreen(fromBottomNav: fromBottomNav),
        );
      case AppConstants.checkoutRoute:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const PlaceholderScreen(title: 'Checkout'),
        );
      case AppConstants.orderSuccessRoute:
        final orderId = settings.arguments as String?;
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => PlaceholderScreen(title: 'Order Success: ${orderId ?? ""}'),
        );
      case AppConstants.profileRoute:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const ProfileScreen(),
        );
      default:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const PlaceholderScreen(title: 'Page Not Found'),
        );
    }
  }
}

// Temporary placeholder screen for routes not yet implemented
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 16),
            const Text('This screen is coming soon!'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
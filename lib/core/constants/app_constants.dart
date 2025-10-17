import 'package:flutter/material.dart';

class AppConstants {
  // App Info
  static const String appName = 'Brew Cafe';
  static const String appVersion = '1.0.0';

  // API Endpoints (for future API integration)
  static const String baseUrl = 'https://api.brewcafe.com';
  static const String coffeeEndpoint = '/api/coffees';

  // Spacing
  static const double spacingXXS = 4.0;
  static const double spacingXS = 8.0;
  static const double spacingS = 12.0;
  static const double spacingM = 16.0;
  static const double spacingL = 20.0;
  static const double spacingXL = 24.0;
  static const double spacingXXL = 32.0;
  static const double spacingXXXL = 48.0;

  // Border Radius
  static const double borderRadiusS = 8.0;
  static const double borderRadiusM = 12.0;
  static const double borderRadiusL = 16.0;
  static const double borderRadiusXL = 20.0;
  static const double borderRadiusXXL = 24.0;

  // Shadows
  static const List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Color.fromRGBO(111, 78, 55, 0.1),
      blurRadius: 8,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> elevatedShadow = [
    BoxShadow(
      color: Color.fromRGBO(111, 78, 55, 0.15),
      blurRadius: 16,
      offset: Offset(0, 8),
    ),
  ];

  // Animation Durations
  static const Duration animationDurationFast = Duration(milliseconds: 150);
  static const Duration animationDurationNormal = Duration(milliseconds: 300);
  static const Duration animationDurationSlow = Duration(milliseconds: 500);

  // Layout Dimensions
  static const double appBarHeight = 56.0;
  static const double bottomNavHeight = 80.0;
  static const double cardHeight = 200.0;
  static const double categoryCardHeight = 120.0;
  static const double productImageHeight = 160.0;

  // Grid Layout
  static const int gridCrossAxisCount = 2;
  static const double gridAspectRatio = 0.8;

  // Typography Scale
  static const double fontSizeXS = 12.0;
  static const double fontSizeS = 14.0;
  static const double fontSizeM = 16.0;
  static const double fontSizeL = 18.0;
  static const double fontSizeXL = 20.0;
  static const double fontSizeXXL = 24.0;
  static const double fontSizeXXXL = 32.0;

  // Icon Sizes
  static const double iconSizeS = 16.0;
  static const double iconSizeM = 20.0;
  static const double iconSizeL = 24.0;
  static const double iconSizeXL = 32.0;
  static const double iconSizeXXL = 48.0;

  // Pagination
  static const int itemsPerPage = 20;
  static const int initialPage = 1;

  // Cart Limits
  static const int maxCartItems = 99;
  static const int minCartQuantity = 1;

  // Search
  static const int minSearchLength = 2;
  static const Duration searchDebounce = Duration(milliseconds: 300);

  // Network
  static const Duration timeoutDuration = Duration(seconds: 30);
  static const int maxRetries = 3;

  // Local Storage Keys
  static const String userTokenKey = 'user_token';
  static const String userDataKey = 'user_data';
  static const String themePreferenceKey = 'theme_preference';
  static const String cartDataKey = 'cart_data';
  static const String favoritesKey = 'favorites';

  // Asset Paths
  static const String imagesPath = 'assets/images/';
  static const String animationsPath = 'assets/animations/';
  static const String fontsPath = 'assets/fonts/';

  // Placeholders
  static const String defaultCoffeeImage = '${imagesPath}default_coffee.jpg';
  static const String defaultUserAvatar = '${imagesPath}default_avatar.png';

  // Regex Patterns
  static const String emailRegex = r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+';
  static const String phoneRegex = r'^\+?[1-9]\d{9,14}$';

  // Coffee Categories
  static const List<String> categories = [
    'All',
    'Hot Coffee',
    'Cold Brew',
    'Specialty',
    'Seasonal',
  ];

  // Coffee Sizes
  static const List<String> sizes = ['Small', 'Medium', 'Large'];

  // Customization Options
  static const Map<String, double> customizationPrices = {
    'extra_shot': 0.75,
    'whipped_cream': 0.50,
    'caramel_syrup': 0.60,
    'vanilla_syrup': 0.60,
    'sugar_free': 0.00,
    'decaf': 0.25,
  };

  // Routes
  static const String splashRoute = '/';
  static const String homeRoute = '/home';
  static const String menuRoute = '/menu';
  static const String productDetailsRoute = '/product-details';
  static const String cartRoute = '/cart';
  static const String checkoutRoute = '/checkout';
  static const String orderSuccessRoute = '/order-success';
  static const String profileRoute = '/profile';

  // Animations
  static const String splashAnimation = '${animationsPath}splash.json';
  static const String successAnimation = '${animationsPath}success.json';
}
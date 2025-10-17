import '../models/models.dart';

/// Get the appropriate image path for a category
String getCategoryImagePath(CoffeeCategory category) {
  switch (category) {
    case CoffeeCategory.espresso:
      return 'assets/images/espresso.jpg';
    case CoffeeCategory.cappuccino:
      return 'assets/images/cappuccino.jpg';
    case CoffeeCategory.latte:
      return 'assets/images/latte.jpg';
    case CoffeeCategory.pastry:
      return 'assets/images/pasteries.jpg';
  }
}

/// Get image path with fallback to category image
String getImagePathWithFallback(CoffeeModel coffee) {
  // If coffee has an asset image path, use it
  if (coffee.image.startsWith('assets/')) {
    return coffee.image;
  }
  // Otherwise fallback to category image
  return getCategoryImagePath(coffee.category);
}
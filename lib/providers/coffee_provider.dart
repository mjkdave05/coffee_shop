import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';

// Provider for all coffee items
final coffeeItemsProvider = StateNotifierProvider<CoffeeNotifier, List<CoffeeModel>>((ref) {
  return CoffeeNotifier();
});

// Provider for filtered coffee items based on category
final filteredCoffeeProvider = Provider.family<List<CoffeeModel>, CoffeeCategory?>((ref, category) {
  final coffees = ref.watch(coffeeItemsProvider);
  if (category == null) return coffees;
  return coffees.where((coffee) => coffee.category == category).toList();
});

// Provider for searching coffee items
final searchedCoffeeProvider = Provider.family<List<CoffeeModel>, String>((ref, query) {
  final coffees = ref.watch(coffeeItemsProvider);
  if (query.isEmpty) return coffees;
  return coffees.where((coffee) =>
    coffee.name.toLowerCase().contains(query.toLowerCase()) ||
    coffee.description.toLowerCase().contains(query.toLowerCase())
  ).toList();
});

// Provider for coffee categories
final coffeeCategoriesProvider = Provider<List<CoffeeCategory>>((ref) {
  return CoffeeCategory.values;
});

// Provider for getting a specific coffee by id
final coffeeByIdProvider = Provider.family<CoffeeModel?, String>((ref, id) {
  final coffees = ref.watch(coffeeItemsProvider);
  try {
    return coffees.firstWhere((coffee) => coffee.id == id);
  } on StateError {
    return null; // Not found
  }
});

class CoffeeNotifier extends StateNotifier<List<CoffeeModel>> {
  CoffeeNotifier() : super(_sampleCoffees);

  // Get coffee by id
  CoffeeModel? getCoffeeById(String id) {
    try {
      return state.firstWhere((coffee) => coffee.id == id);
    } on StateError {
      return null; // Not found
    }
  }

  // Toggle favorite status
  CoffeeModel toggleFavorite(String id) {
    final coffee = getCoffeeById(id);
    if (coffee == null) throw Exception('Coffee not found');

    // For now, we'll just return the coffee as there's no favorite field
    return coffee;
  }

  // Update coffee rating
  void updateRating(String id, double rating) {
    final coffee = getCoffeeById(id);
    if (coffee == null) return;

    final updatedCoffee = coffee.copyWith(rating: rating);
    final updatedList = state.map((c) => c.id == id ? updatedCoffee : c).toList();
    state = updatedList;
  }

  // Search coffees
  List<CoffeeModel> searchCoffees(String query) {
    if (query.isEmpty) return state;
    return state.where((coffee) =>
      coffee.name.toLowerCase().contains(query.toLowerCase()) ||
      coffee.description.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }
}

// Sample coffee data with category-based images
final List<CoffeeModel> _sampleCoffees = [
  CoffeeModel(
    id: '1',
    name: 'Classic Espresso',
    description: 'Rich, bold shot of pure coffee essence',
    image: 'assets/images/espresso.jpg',
    price: 3.50,
    category: CoffeeCategory.espresso,
    rating: 4.8,
  ),
  CoffeeModel(
    id: '2',
    name: 'Macchiato',
    description: 'Bold espresso with a dollop of foamed milk',
    image: 'assets/images/espresso.jpg',
    price: 4.25,
    category: CoffeeCategory.espresso,
    rating: 4.5,
  ),
  CoffeeModel(
    id: '3',
    name: 'Americano',
    description: 'Espresso diluted with hot water',
    image: 'assets/images/espresso.jpg',
    price: 3.75,
    category: CoffeeCategory.espresso,
    rating: 4.4,
  ),
  CoffeeModel(
    id: '4',
    name: 'Ristretto',
    description: 'Short, intense espresso shot',
    image: 'assets/images/espresso.jpg',
    price: 3.25,
    category: CoffeeCategory.espresso,
    rating: 4.6,
  ),
  CoffeeModel(
    id: '5',
    name: 'Classic Cappuccino',
    description: 'Equal parts espresso, steamed milk, and foam',
    image: 'assets/images/cappuccino.jpg',
    price: 4.75,
    category: CoffeeCategory.cappuccino,
    rating: 4.7,
  ),
  CoffeeModel(
    id: '6',
    name: 'Mocha Cappuccino',
    description: 'Delicious cappuccino with rich chocolate syrup',
    image: 'assets/images/cappuccino.jpg',
    price: 5.25,
    category: CoffeeCategory.cappuccino,
    rating: 4.9,
  ),
  CoffeeModel(
    id: '7',
    name: 'Hazelnut Cappuccino',
    description: 'Creamy cappuccino with nutty hazelnut flavor',
    image: 'assets/images/cappuccino.jpg',
    price: 5.00,
    category: CoffeeCategory.cappuccino,
    rating: 4.8,
  ),
  CoffeeModel(
    id: '8',
    name: 'White Chocolate Cappuccino',
    description: 'Sweet white chocolate harmonizes with robust espresso',
    image: 'assets/images/cappuccino.jpg',
    price: 5.50,
    category: CoffeeCategory.cappuccino,
    rating: 4.8,
  ),
  CoffeeModel(
    id: '9',
    name: 'Vanilla Latte',
    description: 'Smooth espresso with steamed milk and sweet vanilla syrup',
    image: 'assets/images/latte.jpg',
    price: 5.25,
    category: CoffeeCategory.latte,
    rating: 4.9,
  ),
  CoffeeModel(
    id: '10',
    name: 'Caramel Latte',
    description: 'Rich latte with buttery caramel sauce and sea salt',
    image: 'assets/images/latte.jpg',
    price: 5.50,
    category: CoffeeCategory.latte,
    rating: 4.7,
  ),
  CoffeeModel(
    id: '11',
    name: 'Cinnamon Latte',
    description: 'Warm spicy cinnamon blended with smooth espresso milk',
    image: 'assets/images/latte.jpg',
    price: 5.75,
    category: CoffeeCategory.latte,
    rating: 4.8,
  ),
  CoffeeModel(
    id: '12',
    name: 'Pumpkin Spice Latte',
    description: 'Seasonal favorite with pumpkin and fall spices',
    image: 'assets/images/latte.jpg',
    price: 6.00,
    category: CoffeeCategory.latte,
    rating: 5.0,
  ),
  CoffeeModel(
    id: '13',
    name: 'Blueberry Muffin',
    description: 'Fluffy muffin bursting with fresh blueberries',
    image: 'assets/images/pasteries.jpg',
    price: 4.50,
    category: CoffeeCategory.pastry,
    rating: 4.6,
  ),
  CoffeeModel(
    id: '14',
    name: 'Croissant',
    description: 'Buttery, flaky French pastry',
    image: 'assets/images/pasteries.jpg',
    price: 3.75,
    category: CoffeeCategory.pastry,
    rating: 4.8,
  ),
  CoffeeModel(
    id: '15',
    name: 'Cinnamon Roll',
    description: 'Soft, gooey cinnamon roll with cream cheese icing',
    image: 'assets/images/pasteries.jpg',
    price: 5.25,
    category: CoffeeCategory.pastry,
    rating: 4.9,
  ),
  CoffeeModel(
    id: '16',
    name: 'Banana Bread',
    description: 'Moist, sweet banana bread made with ripened bananas',
    image: 'assets/images/pasteries.jpg',
    price: 4.25,
    category: CoffeeCategory.pastry,
    rating: 4.7,
  ),
];
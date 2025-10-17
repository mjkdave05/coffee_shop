# Brew Cafe - MVVM Architecture Documentation

## Project Structure

```
lib/
├── core/                      # Core application files
│   ├── constants/            # App-wide constants
│   ├── routes/               # Route definitions
│   └── themes/               # Theme configurations
│
├── models/                    # Data Models (M in MVVM)
│   ├── cart_item.dart        # Cart item model
│   ├── coffee_model.dart     # Coffee model with enums
│   ├── order.dart            # Order model
│   ├── user_model.dart       # User model
│   └── models.dart           # Barrel export file
│
├── viewmodels/                # ViewModels (VM in MVVM)
│   ├── cart_viewmodel.dart   # Cart business logic
│   ├── checkout_viewmodel.dart
│   ├── favorites_viewmodel.dart  # Favorites management
│   ├── home_viewmodel.dart   # Home screen logic
│   ├── menu_viewmodel.dart   # Menu filtering logic
│   ├── splash_viewmodel.dart
│   └── viewmodels.dart       # Barrel export file
│
├── providers/                 # Riverpod Providers (State Management)
│   ├── cart_provider.dart    # Cart state provider
│   ├── coffee_provider.dart  # Coffee data provider
│   ├── user_provider.dart    # User state provider
│   └── providers.dart        # Barrel export file
│
├── views/                     # UI Views (V in MVVM)
│   ├── cart/                 # Cart screen
│   ├── checkout/             # Checkout screen
│   ├── home/                 # Home screen
│   ├── menu/                 # Menu screen
│   ├── product_details/      # Product details screen
│   ├── profile/              # Profile and related screens
│   │   ├── profile_screen.dart
│   │   ├── orders_screen.dart
│   │   ├── favorites_screen.dart
│   │   ├── addresses_screen.dart
│   │   ├── payment_methods_screen.dart
│   │   ├── notifications_screen.dart
│   │   └── help_support_screen.dart
│   ├── splash/               # Splash screen
│   └── views.dart            # Barrel export file
│
├── widgets/                   # Reusable UI Components
│   ├── category_card.dart
│   ├── custom_app_bar.dart
│   ├── featured_coffee_card.dart
│   ├── main_bottom_navigation_bar.dart
│   ├── main_navigation_wrapper.dart
│   └── widgets.dart          # Barrel export file
│
├── services/                  # External Services (API, Storage, etc.)
│   └── (Future: API services, local storage, etc.)
│
├── utils/                     # Utility Functions
│   └── image_utils.dart
│
└── main.dart                  # Application entry point
```

## MVVM Architecture Explained

### Model (M)
**Location:** `lib/models/`

Models represent the data structure and business entities of the application.

**Examples:**
- `CoffeeModel`: Represents a coffee item with properties like name, price, category, rating
- `CartItemModel`: Represents an item in the shopping cart
- `UserModel`: Represents user information
- `OrderModel`: Represents an order

**Responsibilities:**
- Define data structures
- Data validation
- Business rules related to data
- Serialization/Deserialization (if needed)

### ViewModel (VM)
**Location:** `lib/viewmodels/`

ViewModels contain the business logic and state management for views. They act as a bridge between Models and Views.

**Examples:**

#### FavoritesViewModel
```dart
class FavoritesViewModel extends StateNotifier<Set<String>> {
  void toggleFavorite(String coffeeId) { ... }
  void addFavorite(String coffeeId) { ... }
  void removeFavorite(String coffeeId) { ... }
  bool isFavorite(String coffeeId) { ... }
}
```

**Responsibilities:**
- Business logic
- State management
- Data transformation
- Validation
- Communication with services/providers
- No direct UI dependencies

### View (V)
**Location:** `lib/views/`

Views are the UI layer that displays data and captures user interactions.

**Examples:**
- `HomeScreen`: Displays featured coffees and categories
- `MenuScreen`: Shows filterable coffee menu
- `FavoritesScreen`: Displays favorited coffees
- `CartScreen`: Shows cart items

**Responsibilities:**
- Display UI
- Capture user input
- Observe ViewModel state
- Trigger ViewModel methods
- No business logic

## State Management with Riverpod

### Providers
**Location:** `lib/providers/`

Providers manage application state and provide data to the UI.

**Types Used:**

1. **StateNotifierProvider**: For mutable state
   ```dart
   final favoritesViewModelProvider = 
       StateNotifierProvider<FavoritesViewModel, Set<String>>((ref) {
     return FavoritesViewModel();
   });
   ```

2. **Provider**: For computed/derived state
   ```dart
   final isFavoriteProvider = Provider.family<bool, String>((ref, coffeeId) {
     final favorites = ref.watch(favoritesViewModelProvider);
     return favorites.contains(coffeeId);
   });
   ```

3. **FutureProvider**: For asynchronous data
4. **StreamProvider**: For real-time data streams

## Data Flow

```
User Interaction (View)
    ↓
ViewModel Method Call
    ↓
Business Logic Execution
    ↓
State Update (Provider)
    ↓
UI Rebuild (View)
```

### Example: Adding to Favorites

1. **User taps favorite button** (View)
   ```dart
   onTap: () {
     ref.read(favoritesViewModelProvider.notifier)
        .toggleFavorite(coffee.id);
   }
   ```

2. **ViewModel processes the request**
   ```dart
   void toggleFavorite(String coffeeId) {
     if (state.contains(coffeeId)) {
       state = {...state}..remove(coffeeId);
     } else {
       state = {...state, coffeeId};
     }
   }
   ```

3. **State updates and UI rebuilds**
   ```dart
   final isFavorite = ref.watch(isFavoriteProvider(coffee.id));
   Icon(
     isFavorite ? Icons.favorite : Icons.favorite_border,
     color: isFavorite ? Colors.red : Colors.brown,
   )
   ```

## Key Features

### 1. Favorites System
- **ViewModel**: `FavoritesViewModel`
- **Provider**: `favoritesViewModelProvider`
- **Views**: Home, Menu, Favorites screens
- **Features**: Toggle favorites, persist state across screens

### 2. Shopping Cart
- **ViewModel**: `CartViewModel`
- **Provider**: `cartItemsProvider`
- **Views**: Cart, Checkout screens
- **Features**: Add/remove items, update quantities, calculate totals

### 3. Coffee Menu
- **ViewModel**: `MenuViewModel`
- **Provider**: `coffeeItemsProvider`
- **Views**: Home, Menu screens
- **Features**: Filter by category, search, display items

## Best Practices

### 1. Separation of Concerns
- ✅ Views only handle UI
- ✅ ViewModels handle business logic
- ✅ Models define data structures
- ✅ Providers manage state

### 2. Dependency Injection
- Use Riverpod for dependency injection
- ViewModels don't depend on Views
- Views depend on ViewModels through Providers

### 3. Testability
- ViewModels can be tested independently
- Mock providers for testing
- No UI dependencies in business logic

### 4. Code Organization
- Use barrel files (exports) for clean imports
- Group related files in folders
- Follow consistent naming conventions

### 5. State Management
- Use `ConsumerWidget` or `ConsumerStatefulWidget` for reactive UI
- Use `ref.watch()` to observe state
- Use `ref.read()` to trigger actions
- Use `Provider.family` for parameterized providers

## Common Patterns

### Pattern 1: Reactive UI
```dart
class MyScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(myViewModelProvider);
    return Text(state.value);
  }
}
```

### Pattern 2: Action Trigger
```dart
onPressed: () {
  ref.read(myViewModelProvider.notifier).performAction();
}
```

### Pattern 3: Computed State
```dart
final computedProvider = Provider((ref) {
  final data = ref.watch(dataProvider);
  return data.map((item) => item.transform()).toList();
});
```

## Future Enhancements

### Services Layer
Add services for:
- API communication
- Local storage (SharedPreferences, Hive)
- Authentication
- Analytics
- Push notifications

### Repository Pattern
Implement repositories to abstract data sources:
```
ViewModel → Repository → (API Service / Local Storage)
```

### Use Cases / Interactors
For complex business logic, add a use cases layer:
```
ViewModel → Use Case → Repository → Service
```

## Resources

- [Riverpod Documentation](https://riverpod.dev/)
- [Flutter MVVM Guide](https://flutter.dev/docs/development/data-and-backend/state-mgmt)
- [Clean Architecture in Flutter](https://resocoder.com/flutter-clean-architecture-tdd/)

---

**Last Updated:** October 2024
**Architecture Version:** 1.0

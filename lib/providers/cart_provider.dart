import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';

// Provider for cart items
final cartItemsProvider = StateNotifierProvider<CartNotifier, List<CartItemModel>>((ref) {
  return CartNotifier();
});

// Provider for cart total price
final cartTotalProvider = Provider<double>((ref) {
  final cartItems = ref.watch(cartItemsProvider);
  return cartItems.fold(0.0, (total, item) => total + item.totalPrice);
});

// Provider for cart items count
final cartItemsCountProvider = Provider<int>((ref) {
  final cartItems = ref.watch(cartItemsProvider);
  return cartItems.fold(0, (total, item) => total + item.quantity);
});

// Provider for checking if cart is empty
final isCartEmptyProvider = Provider<bool>((ref) {
  return ref.watch(cartItemsCountProvider) == 0;
});

class CartNotifier extends StateNotifier<List<CartItemModel>> {
  CartNotifier() : super([]);

  // Add item to cart
  void addItem(CoffeeModel coffee) {
    final existingItemIndex = state.indexWhere(
      (item) => item.coffee.id == coffee.id,
    );

    if (existingItemIndex != -1) {
      // Item exists, increase quantity
      final existingItem = state[existingItemIndex];
      final updatedQuantity = existingItem.quantity + 1;
      if (updatedQuantity <= 99) {
        _updateItem(existingItemIndex, quantity: updatedQuantity);
      }
    } else {
      // Add new item
      final cartItem = CartItemModel(
        coffee: coffee,
        quantity: 1,
      );
      state = [...state, cartItem];
    }
  }

  // Update item quantity
  void updateQuantity(int index, int quantity) {
    if (quantity < 1 || quantity > 99) return;
    _updateItem(index, quantity: quantity);
  }

  // Increase quantity
  void increaseQuantity(int index) {
    final item = state[index];
    if (item.quantity < 99) {
      updateQuantity(index, item.quantity + 1);
    }
  }

  // Decrease quantity
  void decreaseQuantity(int index) {
    final item = state[index];
    if (item.quantity > 1) {
      updateQuantity(index, item.quantity - 1);
    }
  }

  // Remove item from cart
  void removeItem(int index) {
    state = state.where((item) => item != state[index]).toList();
  }

  // Clear cart
  void clearCart() {
    state = [];
  }

  // Get item count by coffee id
  int getItemCount(String coffeeId) {
    try {
      final item = state.firstWhere((item) => item.coffee.id == coffeeId);
      return item.quantity;
    } catch (e) {
      return 0; // Coffee not found in cart
    }
  }

  // Check if coffee is in cart
  bool isInCart(String coffeeId) {
    return state.any((item) => item.coffee.id == coffeeId);
  }

  // Private helper method
  void _updateItem(int index, {int? quantity}) {
    final updatedItems = List<CartItemModel>.from(state);
    updatedItems[index] = updatedItems[index].updateQuantity(quantity ?? updatedItems[index].quantity);
    state = updatedItems;
  }
}
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';

class CartViewModel extends StateNotifier<CartState> {
  CartViewModel() : super(const CartState());

  void setCartItems(List<CartItemModel> items) {
    state = state.copyWith(cartItems: items);
  }

  void addItem(CoffeeModel coffee) {
    final existingItemIndex = state.cartItems.indexWhere(
      (item) => item.coffee.id == coffee.id,
    );

    if (existingItemIndex != -1) {
      // Item exists, increase quantity
      final existingItem = state.cartItems[existingItemIndex];
      final updatedItem = existingItem.copyWith(
        quantity: existingItem.quantity + 1,
      );
      final updatedItems = List<CartItemModel>.from(state.cartItems);
      updatedItems[existingItemIndex] = updatedItem;
      state = state.copyWith(cartItems: updatedItems);
    } else {
      // Add new item
      final newItem = CartItemModel(
        coffee: coffee,
        quantity: 1,
      );
      state = state.copyWith(
        cartItems: [...state.cartItems, newItem],
      );
    }
  }

  void updateQuantity(int index, int quantity) {
    if (quantity < 1 || quantity > 99) return;

    final updatedItems = List<CartItemModel>.from(state.cartItems);
    updatedItems[index] = updatedItems[index].copyWith(quantity: quantity);
    state = state.copyWith(cartItems: updatedItems);
  }

  void increaseQuantity(int index) {
    final item = state.cartItems[index];
    if (item.quantity < 99) {
      updateQuantity(index, item.quantity + 1);
    }
  }

  void decreaseQuantity(int index) {
    final item = state.cartItems[index];
    if (item.quantity > 1) {
      updateQuantity(index, item.quantity - 1);
    }
  }

  void removeItem(int index) {
    final updatedItems = List<CartItemModel>.from(state.cartItems);
    updatedItems.removeAt(index);
    state = state.copyWith(cartItems: updatedItems);
  }

  void clearCart() {
    state = state.copyWith(cartItems: []);
  }

  double get totalPrice {
    return state.cartItems.fold(0.0, (total, item) => total + item.totalPrice);
  }

  int get totalItems {
    return state.cartItems.fold(0, (total, item) => total + item.quantity);
  }

  bool get isEmpty => state.cartItems.isEmpty;
}

class CartState {
  final List<CartItemModel> cartItems;

  const CartState({
    this.cartItems = const [],
  });

  CartState copyWith({
    List<CartItemModel>? cartItems,
  }) {
    return CartState(
      cartItems: cartItems ?? this.cartItems,
    );
  }
}

// Provider for cart view model
final cartViewModelProvider = StateNotifierProvider<CartViewModel, CartState>((ref) {
  return CartViewModel();
});
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';

enum PaymentMethod { creditCard, debitCard, paypal, applePay, googlePay, cash }

class CheckoutViewModel extends StateNotifier<CheckoutState> {
  CheckoutViewModel() : super(const CheckoutState());

  void setCartItems(List<CartItemModel> items) {
    state = state.copyWith(cartItems: items);
  }

  void updateDeliveryAddress(String address) {
    state = state.copyWith(deliveryAddress: address);
  }

  void selectPaymentMethod(PaymentMethod method) {
    state = state.copyWith(selectedPaymentMethod: method);
  }

  void addNotes(String notes) {
    state = state.copyWith(notes: notes);
  }

  double get subtotal {
    return state.cartItems.fold(0.0, (total, item) => total + item.totalPrice);
  }

  double get tax => subtotal * 0.08; // 8% tax

  double get deliveryFee => 2.99;

  double get total => subtotal + tax + deliveryFee;

  bool get canPlaceOrder {
    return state.deliveryAddress.isNotEmpty &&
           state.selectedPaymentMethod != null &&
           state.cartItems.isNotEmpty;
  }

  Future<bool> placeOrder() async {
    if (!canPlaceOrder) return false;

    state = state.copyWith(isLoading: true);

    // Simulate order processing
    await Future.delayed(const Duration(seconds: 2));

    // In a real app, this would call an API
    state = state.copyWith(isLoading: false);

    return true; // Order processed successfully
  }

  void clearCheckout() {
    state = const CheckoutState();
  }
}

class CheckoutState {
  final List<CartItemModel> cartItems;
  final String deliveryAddress;
  final String notes;
  final PaymentMethod? selectedPaymentMethod;
  final bool isLoading;
  final String? error;

  const CheckoutState({
    this.cartItems = const [],
    this.deliveryAddress = '',
    this.notes = '',
    this.selectedPaymentMethod,
    this.isLoading = false,
    this.error,
  });

  CheckoutState copyWith({
    List<CartItemModel>? cartItems,
    String? deliveryAddress,
    String? notes,
    PaymentMethod? selectedPaymentMethod,
    bool? isLoading,
    String? error,
  }) {
    return CheckoutState(
      cartItems: cartItems ?? this.cartItems,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      notes: notes ?? this.notes,
      selectedPaymentMethod: selectedPaymentMethod,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  String get selectedPaymentMethodName {
    switch (selectedPaymentMethod) {
      case PaymentMethod.creditCard: return 'Credit Card';
      case PaymentMethod.debitCard: return 'Debit Card';
      case PaymentMethod.paypal: return 'PayPal';
      case PaymentMethod.applePay: return 'Apple Pay';
      case PaymentMethod.googlePay: return 'Google Pay';
      case PaymentMethod.cash: return 'Cash';
      default: return 'Select Payment Method';
    }
  }
}

// Provider for checkout view model
final checkoutViewModelProvider = StateNotifierProvider<CheckoutViewModel, CheckoutState>((ref) {
  return CheckoutViewModel();
});
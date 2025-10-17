import 'coffee_model.dart';

class CartItemModel {
  final CoffeeModel coffee;
  final int quantity;

  const CartItemModel({
    required this.coffee,
    required this.quantity,
  });

  double get totalPrice => coffee.price * quantity;

  CartItemModel copyWith({
    CoffeeModel? coffee,
    int? quantity,
  }) {
    return CartItemModel(
      coffee: coffee ?? this.coffee,
      quantity: quantity ?? this.quantity,
    );
  }

  CartItemModel updateQuantity(int newQuantity) {
    return copyWith(quantity: newQuantity.clamp(1, 99));
  }

  String get formattedTotalPrice => '\$${totalPrice.toStringAsFixed(2)}';

  @override
  String toString() => 'CartItemModel: ${coffee.name} x$quantity';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CartItemModel &&
           other.coffee.id == coffee.id; // Same coffee makes them equal
  }

  @override
  int get hashCode => coffee.id.hashCode;
}
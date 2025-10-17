import 'cart_item.dart';

enum OrderStatus {
  pending,
  confirmed,
  preparing,
  ready,
  completed,
  cancelled
}

enum PaymentMethod { creditCard, debitCard, paypal, applePay, googlePay, cash }

class Order {
  final String id;
  final String userId;
  final List<CartItemModel> items;
  final double subtotal;
  final double tax;
  final double deliveryFee;
  final double total;
  final OrderStatus status;
  final PaymentMethod paymentMethod;
  final DateTime orderDate;
  final DateTime? estimatedDeliveryTime;
  final DateTime? completedAt;
  final String? notes;
  final String? deliveryAddress;

  const Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.tax,
    required this.deliveryFee,
    required this.total,
    required this.status,
    required this.paymentMethod,
    required this.orderDate,
    this.estimatedDeliveryTime,
    this.completedAt,
    this.notes,
    this.deliveryAddress,
  });

  static Order fromCartItems({
    required String orderId,
    required String userId,
    required List<CartItemModel> cartItems,
    required PaymentMethod paymentMethod,
    String? deliveryAddress,
    String? notes,
  }) {
    const taxRate = 0.08; // 8% tax
    const deliveryFee = 2.99;

    final subtotal = cartItems.fold<double>(
      0.0,
      (sum, item) => sum + item.totalPrice,
    );

    final tax = subtotal * taxRate;
    final total = subtotal + tax + deliveryFee;

    return Order(
      id: orderId,
      userId: userId,
      items: cartItems,
      subtotal: subtotal,
      tax: tax,
      deliveryFee: deliveryFee,
      total: total,
      status: OrderStatus.pending,
      paymentMethod: paymentMethod,
      orderDate: DateTime.now(),
      notes: notes,
      deliveryAddress: deliveryAddress,
      estimatedDeliveryTime: DateTime.now().add(const Duration(minutes: 25)),
    );
  }

  Order copyWith({
    String? id,
    String? userId,
    List<CartItemModel>? items,
    double? subtotal,
    double? tax,
    double? deliveryFee,
    double? total,
    OrderStatus? status,
    PaymentMethod? paymentMethod,
    DateTime? orderDate,
    DateTime? estimatedDeliveryTime,
    DateTime? completedAt,
    String? notes,
    String? deliveryAddress,
  }) {
    return Order(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      tax: tax ?? this.tax,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      total: total ?? this.total,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      orderDate: orderDate ?? this.orderDate,
      estimatedDeliveryTime: estimatedDeliveryTime ?? this.estimatedDeliveryTime,
      completedAt: completedAt ?? this.completedAt,
      notes: notes ?? this.notes,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
    );
  }

  Order markAsConfirmed() => copyWith(status: OrderStatus.confirmed);
  Order markAsPreparing() => copyWith(status: OrderStatus.preparing);
  Order markAsReady() => copyWith(status: OrderStatus.ready);
  Order markAsCompleted() => copyWith(status: OrderStatus.completed, completedAt: DateTime.now());
  Order markAsCancelled() => copyWith(status: OrderStatus.cancelled);

  bool get canBeCancelled => status == OrderStatus.pending || status == OrderStatus.confirmed;
  bool get isCompleted => status == OrderStatus.completed;
  bool get isActive => status.index < OrderStatus.completed.index;

  String get statusText => switch (status) {
        OrderStatus.pending => 'Order Placed',
        OrderStatus.confirmed => 'Confirmed',
        OrderStatus.preparing => 'Preparing',
        OrderStatus.ready => 'Ready for Pickup',
        OrderStatus.completed => 'Completed',
        OrderStatus.cancelled => 'Cancelled',
      };

  String get paymentMethodText => switch (paymentMethod) {
        PaymentMethod.creditCard => 'Credit Card',
        PaymentMethod.debitCard => 'Debit Card',
        PaymentMethod.paypal => 'PayPal',
        PaymentMethod.applePay => 'Apple Pay',
        PaymentMethod.googlePay => 'Google Pay',
        PaymentMethod.cash => 'Cash',
      };

  String get formattedSubtotal => '\$${subtotal.toStringAsFixed(2)}';
  String get formattedTax => '\$${tax.toStringAsFixed(2)}';
  String get formattedDeliveryFee => '\$${deliveryFee.toStringAsFixed(2)}';
  String get formattedTotal => '\$${total.toStringAsFixed(2)}';

  int get itemsCount => items.fold(0, (sum, item) => sum + item.quantity);

  Duration get estimatedTimeRemaining {
    if (estimatedDeliveryTime == null || status == OrderStatus.completed || status == OrderStatus.cancelled) {
      return Duration.zero;
    }
    final remaining = estimatedDeliveryTime!.difference(DateTime.now());
    return remaining.isNegative ? Duration.zero : remaining;
  }

  @override
  String toString() => 'Order #$id: $statusText - $formattedTotal';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Order && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
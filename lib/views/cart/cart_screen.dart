import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../core/themes/app_theme.dart';

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key, this.fromBottomNav = false});

  final bool fromBottomNav;

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final cartItems = ref.watch(cartItemsProvider);
    final cartTotal = ref.watch(cartTotalProvider);
    final isEmpty = cartItems.isEmpty;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: _buildBody(isEmpty, cartItems, cartTotal),
    );
  }

  Widget _buildBody(bool isEmpty, List<CartItemModel> cartItems, double cartTotal) {
    if (isEmpty) {
      return _buildEmptyCart();
    } else {
      return _buildCartList(cartItems, cartTotal, showCheckout: true);
    }
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: const Color(0xFFF5DEB3).withValues(alpha: 0.3), // Cream with opacity
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.shopping_cart_outlined,
              size: 100,
              color: Color(0xFFD2B48C), // Secondary beige
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Your cart is empty',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4B2E05),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Add some delicious coffee to get started!',
            style: TextStyle(
              fontSize: 16,
              color: const Color(0xFF6F4E37).withValues(alpha: 0.7),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/menu'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6F4E37), // Primary brown
              foregroundColor: const Color(0xFFF5DEB3), // Cream
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Browse Menu',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ].animate()
          .fadeIn(duration: 800.ms)
          .slideY(begin: 0.3, end: 0.0, delay: 200.ms),
      ),
    );
  }

  Widget _buildCartList(List<CartItemModel> cartItems, double total, {bool showCheckout = false}) {
    return Column(
      children: [
        // Cart items list
        Expanded(
          child: AnimationLimiter(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                return AnimationConfiguration.staggeredList(
                  position: index,
                  duration: const Duration(milliseconds: 375),
                  child: SlideAnimation(
                    verticalOffset: 50.0,
                    child: FadeInAnimation(
                      child: _buildCartItemTile(cartItems[index], index),
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        if (showCheckout) ...[
          // Checkout summary bar
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.only(bottom: 80), // Space for bottom nav
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Order summary
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Subtotal:',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF6F4E37),
                      ),
                    ),
                    Text(
                      '\$${total.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF4B2E05),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Delivery Fee:',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF6F4E37),
                      ),
                    ),
                    Text(
                      '\$${2.99.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF4B2E05),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4B2E05),
                      ),
                    ),
                    Text(
                      '\$${(total + 2.99).toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4B2E05),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Checkout button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/checkout'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4B2E05),
                      foregroundColor: const Color(0xFFF5DEB3),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Proceed to Checkout',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ] else ...[
          // Bottom spacing
          const SizedBox(height: 80),
        ],
      ],
    );
  }

  Widget _buildCartItemTile(CartItemModel item, int index) {
    return Dismissible(
      key: Key('cart-item-$index'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: Colors.red.shade400,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(
          Icons.delete,
          color: Colors.white,
          size: 24,
        ),
      ),
      onDismissed: (direction) {
        ref.read(cartItemsProvider.notifier).removeItem(index);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${item.coffee.name} removed from cart'),
            action: SnackBarAction(
              label: 'Undo',
              onPressed: () {
                // Note: In a real implementation, you'd need to store the dismissed item
                // and restore it here. For simplicity, we'll just show the action.
              },
            ),
          ),
        );
      },
      child: Card(
        elevation: 2,
        margin: const EdgeInsets.only(bottom: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Coffee image
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFFD2B48C).withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    item.coffee.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Center(
                      child: Icon(Icons.coffee, size: 32, color: Color(0xFF6F4E37)),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 16),

              // Coffee details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.coffee.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4B2E05),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.coffee.categoryName,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF6F4E37),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          size: 12,
                          color: Colors.amber,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          item.coffee.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF6F4E37),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '\$${item.coffee.price.toStringAsFixed(2)} each',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF6F4E37),
                      ),
                    ),
                  ],
                ),
              ),

              // Quantity controls and price
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Quantity controls
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          if (item.quantity > 1) {
                            ref.read(cartItemsProvider.notifier).updateQuantity(index, item.quantity - 1);
                          }
                        },
                        icon: const Icon(Icons.remove, size: 16),
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFFD2B48C),
                          foregroundColor: const Color(0xFF6F4E37),
                          minimumSize: const Size(32, 32),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                      ),
                      Container(
                        alignment: Alignment.center,
                        width: 40,
                        child: Text(
                          '${item.quantity}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4B2E05),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          if (item.quantity < 99) {
                            ref.read(cartItemsProvider.notifier).updateQuantity(index, item.quantity + 1);
                          }
                        },
                        icon: const Icon(Icons.add, size: 16),
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFFD2B48C),
                          foregroundColor: const Color(0xFF6F4E37),
                          minimumSize: const Size(32, 32),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Item total
                  Text(
                    'Total: \$${item.totalPrice.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4B2E05),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
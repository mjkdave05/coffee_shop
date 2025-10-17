import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';

class ProductDetailsScreen extends ConsumerStatefulWidget {
  const ProductDetailsScreen({super.key, required this.coffeeId});

  final String coffeeId;

  @override
  ConsumerState<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends ConsumerState<ProductDetailsScreen> {
  CoffeeSize _selectedSize = CoffeeSize.medium;
  int _quantity = 1;
  CoffeeModel? _coffee;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    // Fetch coffee data once on initialization
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCoffee();
    });
  }

  void _loadCoffee() {
    try {
      final coffees = ref.read(coffeeItemsProvider);
      final coffee = coffees.firstWhere(
        (coffee) => coffee.id == widget.coffeeId,
        orElse: () => throw Exception('Coffee not found'),
      );
      setState(() {
        _coffee = coffee;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5DEB3), // Cream background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const CircleAvatar(
            backgroundColor: Color(0xFF6F4E37),
            child: Icon(Icons.arrow_back, color: Colors.white),
          ),
        ),
        actions: [
          Consumer(
            builder: (context, ref, child) {
              final cartItemsCount = ref.watch(cartItemsCountProvider);
              return Stack(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pushNamed(context, '/cart'),
                    icon: const CircleAvatar(
                      backgroundColor: Color(0xFF6F4E37),
                      child: Icon(Icons.shopping_cart, color: Colors.white),
                    ),
                  ),
                  if (cartItemsCount > 0)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Text(
                          cartItemsCount > 99 ? '99+' : '$cartItemsCount',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF6F4E37)),
              ),
            )
          : _errorMessage != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Color(0xFF6F4E37),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Error loading coffee: $_errorMessage',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Color(0xFF4B2E05)),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Go Back'),
                      ),
                    ],
                  ),
                )
              : _coffee != null
                  ? _buildCoffeeDetails(_coffee!)
                  : const Center(
                      child: Text('Coffee not found'),
                    ),
    );
  }

  Widget _buildCoffeeDetails(CoffeeModel coffee) {
    final price = coffee.getPriceForSize(_selectedSize) * _quantity;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Large image with hero animation
          Hero(
            tag: 'coffee-image-${coffee.id}',
            child: Container(
              height: 300,
              width: double.infinity,
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFD2B48C),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  coffee.image,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Icon(Icons.coffee, size: 80, color: Color(0xFF6F4E37)),
                  ),
                ),
              ),
            ).animate()
              .fadeIn(duration: 600.ms)
              .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.0, 1.0), duration: 600.ms),
          ),

          // Coffee details
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name and rating
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        coffee.name,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4B2E05),
                        ),
                      ).animate()
                        .fadeIn(delay: 200.ms)
                        .slideX(begin: -0.3, end: 0.0, delay: 200.ms),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.amber.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 18),
                          const SizedBox(width: 4),
                          Text(
                            coffee.rating.toStringAsFixed(1),
                            style: const TextStyle(
                              color: Color(0xFF4B2E05),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ).animate()
                      .fadeIn(delay: 300.ms)
                      .slideX(begin: 0.3, end: 0.0, delay: 300.ms),
                  ],
                ),

                const SizedBox(height: 8),

                // Category
                Text(
                  coffee.categoryName,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF6F4E37),
                    fontStyle: FontStyle.italic,
                  ),
                ).animate()
                  .fadeIn(delay: 400.ms),

                const SizedBox(height: 16),

                // Description
                Text(
                  coffee.description,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF4B2E05),
                    height: 1.5,
                  ),
                ).animate()
                  .fadeIn(delay: 500.ms),

                const SizedBox(height: 24),

                // Size selection
                const Text(
                  'Size',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4B2E05),
                  ),
                ).animate()
                  .fadeIn(delay: 600.ms),

                const SizedBox(height: 12),

                Row(
                  children: CoffeeSize.values.map((size) {
                    final isSelected = _selectedSize == size;
                    final displayName = size.name[0].toUpperCase() + size.name.substring(1);

                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedSize = size),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                          decoration: BoxDecoration(
                            color: isSelected ? const Color(0xFF6F4E37) : Colors.white,
                            border: Border.all(
                              color: isSelected ? const Color(0xFF6F4E37) : const Color(0xFFD2B48C),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              Text(
                                displayName,
                                style: TextStyle(
                                  color: isSelected ? Colors.white : const Color(0xFF4B2E05),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '\$${(coffee.getPriceForSize(size)).toStringAsFixed(2)}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isSelected ? const Color(0xFFF5DEB3) : const Color(0xFF6F4E37),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ).animate()
                        .fadeIn(delay: (600 + size.index * 100).ms)
                        .slideY(begin: 0.3, end: 0.0, delay: (600 + size.index * 100).ms),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 24),

                // Quantity selector
                const Text(
                  'Quantity',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4B2E05),
                  ),
                ).animate()
                  .fadeIn(delay: 900.ms),

                const SizedBox(height: 12),

                Row(
                  children: [
                    IconButton(
                      onPressed: _quantity > 1
                        ? () => setState(() => _quantity--)
                        : null,
                      icon: const Icon(Icons.remove),
                      style: IconButton.styleFrom(
                        backgroundColor: _quantity > 1 ? const Color(0xFF6F4E37) : const Color(0xFFD2B48C),
                        foregroundColor: Colors.white,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFFD2B48C)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '$_quantity',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4B2E05),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: _quantity < 99
                        ? () => setState(() => _quantity++)
                        : null,
                      icon: const Icon(Icons.add),
                      style: IconButton.styleFrom(
                        backgroundColor: _quantity < 99 ? const Color(0xFF6F4E37) : const Color(0xFFD2B48C),
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ).animate()
                  .fadeIn(delay: 1000.ms),

                const SizedBox(height: 32),

                // Price and Add to Cart
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5DEB3),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Total Price',
                              style: TextStyle(
                                color: Color(0xFF6F4E37),
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              '\$${price.toStringAsFixed(2)}',
                              style: const TextStyle(
                                color: Color(0xFF4B2E05),
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 150,
                        child: ElevatedButton(
                          onPressed: () {
                            // Add to cart multiple times for quantity
                            for (int i = 0; i < _quantity; i++) {
                              ref.read(cartItemsProvider.notifier).addItem(coffee);
                            }
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${coffee.name} (${_quantity}x) added to cart'),
                                duration: const Duration(seconds: 2),
                                action: SnackBarAction(
                                  label: 'View Cart',
                                  onPressed: () => Navigator.pushNamed(context, '/cart'),
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF4B2E05),
                            foregroundColor: const Color(0xFFF5DEB3),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Add to Cart',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ).animate()
                    .fadeIn(delay: 1100.ms)
                    .slideY(begin: 0.3, end: 0.0, delay: 1100.ms),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
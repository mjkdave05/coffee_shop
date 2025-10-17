import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../providers/providers.dart';
import '../../models/models.dart';
import '../../viewmodels/viewmodels.dart';
import '../../core/themes/app_theme.dart';
import '../../core/constants/app_constants.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key, this.fromBottomNav = false});

  final bool fromBottomNav;

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  CoffeeCategory? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    final allCoffees = ref.watch(coffeeItemsProvider);
    final featuredCoffees = allCoffees.take(3).toList();

    // Filter coffees based on selected category
    final filteredCoffees = _selectedCategory == null
        ? allCoffees
        : allCoffees
            .where((coffee) => coffee.category == _selectedCategory)
            .toList();

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Featured coffee banner carousel
            _buildFeaturedBanner(featuredCoffees),

            // Categories section
            _buildCategoriesSection(),

            // Popular coffees section
            _buildPopularCoffeesSection(filteredCoffees),

            const SizedBox(height: AppConstants.spacingXL),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedBanner(List<CoffeeModel> featuredCoffees) {
    return Container(
      height: 220,
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xFFD2B48C), // Secondary beige
      ),
      child: PageView.builder(
        itemCount: featuredCoffees.length,
        itemBuilder: (context, index) {
          final coffee = featuredCoffees[index];
          return Container(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Special Offer',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4B2E05), // Dark brown
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        coffee.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF6F4E37), // Primary brown
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        coffee.description,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF4B2E05), // Dark brown
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () => Navigator.pushNamed(
                            context, '/product-details',
                            arguments: {'id': coffee.id}),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xFF4B2E05), // Dark brown
                          foregroundColor: const Color(0xFFF5DEB3), // Cream
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 8),
                        ),
                        child: const Text('Order Now'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Hero(
                  tag: 'coffee-image-${coffee.id}',
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        coffee.image,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Center(
                          child: Icon(Icons.coffee,
                              size: 40, color: Color(0xFF6F4E37)),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoriesSection() {
    final categories = [
      {
        'name': 'All',
        'icon': Icons.apps,
        'color': const Color(0xFF8B4513),
        'category': null
      },
      {
        'name': 'Espresso',
        'icon': Icons.local_cafe,
        'color': const Color(0xFF8B4513),
        'category': CoffeeCategory.espresso
      },
      {
        'name': 'Latte',
        'icon': Icons.local_drink,
        'color': const Color(0xFFD2691E),
        'category': CoffeeCategory.latte
      },
      {
        'name': 'Cappuccino',
        'icon': Icons.coffee_maker,
        'color': const Color(0xFFCD853F),
        'category': CoffeeCategory.cappuccino
      },
      {
        'name': 'Pastries',
        'icon': Icons.cake,
        'color': const Color(0xFFF4A460),
        'category': CoffeeCategory.pastry
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Categories',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4B2E05),
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categories.map((category) {
                final isSelected = _selectedCategory == category['category'];
                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF6F4E37)
                        : const Color(0xFFF5DEB3),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _selectedCategory =
                            category['category'] as CoffeeCategory?;
                      });
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            category['icon'] as IconData,
                            size: 24,
                            color: isSelected
                                ? const Color(0xFFF5DEB3)
                                : category['color'] as Color,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            category['name'] as String,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? const Color(0xFFF5DEB3)
                                  : const Color(0xFF4B2E05),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopularCoffeesSection(List<CoffeeModel> coffees) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _selectedCategory == null
                ? 'Popular Coffees'
                : '${_getCategoryDisplayName()} Selection',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4B2E05),
            ),
          ),
          const SizedBox(height: 12),
          coffees.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      children: [
                        Icon(
                          Icons.coffee_outlined,
                          size: 64,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No items in this category',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : AnimationLimiter(
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.80,
                    ),
                    itemCount: coffees.length,
                    itemBuilder: (context, index) {
                      final coffee = coffees[index];
                      return AnimationConfiguration.staggeredGrid(
                        position: index,
                        duration: const Duration(milliseconds: 375),
                        columnCount: 2,
                        child: ScaleAnimation(
                          child: FadeInAnimation(
                            child: _buildCoffeeCard(coffee),
                          ),
                        ),
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }

  String _getCategoryDisplayName() {
    return switch (_selectedCategory) {
      CoffeeCategory.espresso => 'Espresso',
      CoffeeCategory.latte => 'Latte',
      CoffeeCategory.cappuccino => 'Cappuccino',
      CoffeeCategory.pastry => 'Pastries',
      null => 'All',
    };
  }

  Widget _buildCoffeeCard(CoffeeModel coffee) {
    return Card(
      elevation: 4,
      shadowColor: Colors.black.withValues(alpha: 0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () => Navigator.pushNamed(
            context, AppConstants.productDetailsRoute,
            arguments: {'id': coffee.id}),
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Coffee image with favorite button
            Stack(
              children: [
                Hero(
                  tag: 'coffee-image-${coffee.id}',
                  child: ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Container(
                      height: 130,
                      width: double.infinity,
                      color: AppColors.warmBeige.withValues(alpha: 0.5),
                      child: Image.asset(
                        coffee.image,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Center(
                          child: Icon(Icons.coffee,
                              size: 40, color: Color(0xFF6F4E37)),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Consumer(
                    builder: (context, ref, child) {
                      final isFavorite =
                          ref.watch(isFavoriteProvider(coffee.id));
                      return InkWell(
                        onTap: () {
                          ref
                              .read(favoritesViewModelProvider.notifier)
                              .toggleFavorite(coffee.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isFavorite
                                    ? '${coffee.name} removed from favorites'
                                    : '${coffee.name} added to favorites',
                              ),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite
                                ? Colors.red
                                : const Color(0xFF6F4E37),
                            size: 18,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            // Coffee details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Coffee name
                    Text(
                      coffee.name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4B2E05),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),

                    // Rating and category
                    Row(
                      children: [
                        const Icon(Icons.star, size: 11, color: Colors.amber),
                        const SizedBox(width: 3),
                        Text(
                          coffee.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF6F4E37),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 3),
                        const Text(
                          '•',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF6F4E37),
                          ),
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            coffee.categoryName,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF6F4E37),
                              fontWeight: FontWeight.w500,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    // Price and add button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          '\$${coffee.price.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4B2E05),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF6F4E37),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.add,
                            size: 14,
                            color: Color(0xFFF5DEB3),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

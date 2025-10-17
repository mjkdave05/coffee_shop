import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../viewmodels/viewmodels.dart';
import '../../core/themes/app_theme.dart';
import '../../core/constants/app_constants.dart';

class MenuScreen extends ConsumerStatefulWidget {
  const MenuScreen({
    super.key,
    this.initialCategory,
    this.initialFilter,
    this.fromBottomNav = false,
  });

  final CoffeeCategory? initialCategory;
  final String? initialFilter;
  final bool fromBottomNav;

  @override
  ConsumerState<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends ConsumerState<MenuScreen> with TickerProviderStateMixin {
  late TextEditingController _searchController;
  CoffeeCategory? _selectedCategory;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _selectedCategory = widget.initialCategory;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final allCoffees = ref.watch(coffeeItemsProvider);

    // Apply filters
    var filteredCoffees = allCoffees;

    if (_selectedCategory != null) {
      filteredCoffees = filteredCoffees.where((coffee) => coffee.category == _selectedCategory).toList();
    }

    if (_searchQuery.isNotEmpty) {
      filteredCoffees = filteredCoffees.where((coffee) =>
        coffee.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        coffee.description.toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Column(
        children: [
          // Search bar
          Container(
            padding: const EdgeInsets.all(16),
            color: const Color(0xFFF5DEB3),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search coffees and pastries...',
                prefixIcon: const Icon(Icons.search, color: Color(0xFF6F4E37)),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFFD2B48C)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFFD2B48C)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFF6F4E37), width: 2),
                ),
              ),
            ),
          ),

          // Category filters
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildCategoryTab(null, 'All', Icons.apps),
                  ...CoffeeCategory.values.map((category) => 
                    _buildCategoryTab(category, _getCategoryDisplayName(category), _getCategoryIcon(category))
                  ),
                ],
              ),
            ),
          ),

          // Results count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              '${filteredCoffees.length} item${filteredCoffees.length != 1 ? 's' : ''} found',
              style: const TextStyle(
                color: Color(0xFF6F4E37),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // Coffee grid
          Expanded(
            child: filteredCoffees.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.search_off,
                        size: 64,
                        color: Color(0xFFD2B48C),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'No items found',
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFF6F4E37),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Try adjusting your search or filters',
                        style: TextStyle(
                          color: Color(0xFFD2B48C),
                        ),
                      ),
                    ],
                  ),
                )
              : AnimationLimiter(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.80,
                    ),
                    itemCount: filteredCoffees.length,
                    itemBuilder: (context, index) {
                      return AnimationConfiguration.staggeredGrid(
                        position: index,
                        duration: const Duration(milliseconds: 375),
                        columnCount: 2,
                        child: ScaleAnimation(
                          child: FadeInAnimation(
                            child: _buildCoffeeCard(filteredCoffees[index]),
                          ),
                        ),
                      );
                    },
                  ),
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTab(CoffeeCategory? category, String label, IconData icon) {
    final isSelected = _selectedCategory == category;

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
            _selectedCategory = category;
            _searchController.clear();
            _searchQuery = '';
          });
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 20,
                color: isSelected 
                    ? const Color(0xFFF5DEB3) 
                    : const Color(0xFF6F4E37),
              ),
              const SizedBox(width: 8),
              Text(
                label,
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
          context,
          AppConstants.productDetailsRoute,
          arguments: {'id': coffee.id},
        ),
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Coffee image with Hero animation and favorite button
            Stack(
              children: [
                Hero(
                  tag: 'coffee-image-${coffee.id}',
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Container(
                      height: 100,
                      width: double.infinity,
                      color: AppColors.warmBeige.withValues(alpha: 0.5),
                      child: Image.asset(
                        coffee.image,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => const Center(
                          child: Icon(Icons.coffee, size: 40, color: Color(0xFF6F4E37)),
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
                      final isFavorite = ref.watch(isFavoriteProvider(coffee.id));
                      return InkWell(
                        onTap: () {
                          ref.read(favoritesViewModelProvider.notifier).toggleFavorite(coffee.id);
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
                            color: isFavorite ? Colors.red : const Color(0xFF6F4E37),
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
                        fontSize: 13,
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
                            fontSize: 10,
                            color: Color(0xFF6F4E37),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 3),
                        const Text(
                          '•',
                          style: TextStyle(
                            fontSize: 10,
                            color: Color(0xFF6F4E37),
                          ),
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            coffee.categoryName,
                            style: const TextStyle(
                              fontSize: 10,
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

  IconData _getCategoryIcon(CoffeeCategory category) {
    return switch (category) {
      CoffeeCategory.espresso => Icons.local_cafe,
      CoffeeCategory.latte => Icons.local_drink,
      CoffeeCategory.cappuccino => Icons.coffee_maker,
      CoffeeCategory.pastry => Icons.cake,
    };
  }

  String _getCategoryDisplayName(CoffeeCategory category) {
    return category.name[0].toUpperCase() + category.name.substring(1);
  }
}

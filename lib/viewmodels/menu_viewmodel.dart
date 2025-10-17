import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';

class MenuViewModel extends StateNotifier<MenuState> {
  MenuViewModel() : super(const MenuState()) {
    loadMenuItems();
  }

  void loadMenuItems() {
    // Simulate loading menu items
    // In a real app, this would fetch from an API
    state = state.copyWith(isLoading: false);
  }

  void searchItems(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void filterByCategory(CoffeeCategory? category) {
    state = state.copyWith(selectedCategory: category, currentPage: 1);
  }

  void setMenuItems(List<CoffeeModel> items) {
    state = state.copyWith(menuItems: items, isLoading: false);
  }

  List<CoffeeModel> get filteredItems {
    var items = state.menuItems;

    // Filter by category
    if (state.selectedCategory != null) {
      items = items.where((item) => item.category == state.selectedCategory).toList();
    }

    // Filter by search query
    if (state.searchQuery.isNotEmpty) {
      items = items.where((item) =>
        item.name.toLowerCase().contains(state.searchQuery.toLowerCase()) ||
        item.description.toLowerCase().contains(state.searchQuery.toLowerCase())
      ).toList();
    }

    return items;
  }

  void clearSearch() {
    state = state.copyWith(searchQuery: '');
  }

  void loadMore() {
    // In a real app, this would load more items from the API
    state = state.copyWith(currentPage: state.currentPage + 1);
  }
}

class MenuState {
  final bool isLoading;
  final List<CoffeeModel> menuItems;
  final String searchQuery;
  final CoffeeCategory? selectedCategory;
  final int currentPage;
  final int itemsPerPage;

  const MenuState({
    this.isLoading = true,
    this.menuItems = const [],
    this.searchQuery = '',
    this.selectedCategory,
    this.currentPage = 1,
    this.itemsPerPage = 20,
  });

  MenuState copyWith({
    bool? isLoading,
    List<CoffeeModel>? menuItems,
    String? searchQuery,
    CoffeeCategory? selectedCategory,
    int? currentPage,
    int? itemsPerPage,
  }) {
    return MenuState(
      isLoading: isLoading ?? this.isLoading,
      menuItems: menuItems ?? this.menuItems,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory,
      currentPage: currentPage ?? this.currentPage,
      itemsPerPage: itemsPerPage ?? this.itemsPerPage,
    );
  }
}

// Provider for menu view model
final menuViewModelProvider = StateNotifierProvider<MenuViewModel, MenuState>((ref) {
  return MenuViewModel();
});
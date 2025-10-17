import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';

class HomeViewModel extends StateNotifier<HomeState> {
  HomeViewModel() : super(const HomeState()) {
    loadFeaturedCoffees();
  }

  void loadFeaturedCoffees() {
    // Simulate loading featured coffees
    // In a real app, this would fetch from an API
    state = state.copyWith(isLoading: false);
  }

  // This will be called when data is provided from the provider layer
  void setFeaturedCoffees(List<CoffeeModel> coffees) {
    state = state.copyWith(featuredCoffees: coffees, isLoading: false);
  }

  void refresh() {
    state = state.copyWith(isRefreshing: true);
    // Simulate network call
    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(isRefreshing: false);
    });
  }
}

class HomeState {
  final bool isLoading;
  final bool isRefreshing;
  final List<CoffeeModel> featuredCoffees;

  const HomeState({
    this.isLoading = true,
    this.isRefreshing = false,
    this.featuredCoffees = const [],
  });

  HomeState copyWith({
    bool? isLoading,
    bool? isRefreshing,
    List<CoffeeModel>? featuredCoffees,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      featuredCoffees: featuredCoffees ?? this.featuredCoffees,
    );
  }
}

// Provider for home view model
final homeViewModelProvider = StateNotifierProvider<HomeViewModel, HomeState>((ref) {
  return HomeViewModel();
});
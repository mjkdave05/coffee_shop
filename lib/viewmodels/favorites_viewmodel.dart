import 'package:flutter_riverpod/flutter_riverpod.dart';

/// ViewModel for managing favorite coffees
class FavoritesViewModel extends StateNotifier<Set<String>> {
  FavoritesViewModel() : super({});

  /// Toggle favorite status for a coffee
  void toggleFavorite(String coffeeId) {
    if (state.contains(coffeeId)) {
      state = {...state}..remove(coffeeId);
    } else {
      state = {...state, coffeeId};
    }
  }

  /// Add a coffee to favorites
  void addFavorite(String coffeeId) {
    if (!state.contains(coffeeId)) {
      state = {...state, coffeeId};
    }
  }

  /// Remove a coffee from favorites
  void removeFavorite(String coffeeId) {
    if (state.contains(coffeeId)) {
      state = {...state}..remove(coffeeId);
    }
  }

  /// Check if a coffee is favorited
  bool isFavorite(String coffeeId) {
    return state.contains(coffeeId);
  }

  /// Get all favorite coffee IDs
  Set<String> getAllFavorites() {
    return state;
  }

  /// Clear all favorites
  void clearFavorites() {
    state = {};
  }
}

/// Provider for favorites view model
final favoritesViewModelProvider =
    StateNotifierProvider<FavoritesViewModel, Set<String>>((ref) {
  return FavoritesViewModel();
});

/// Provider to check if a specific coffee is favorited
final isFavoriteProvider = Provider.family<bool, String>((ref, coffeeId) {
  final favorites = ref.watch(favoritesViewModelProvider);
  return favorites.contains(coffeeId);
});

/// Provider to get the count of favorites
final favoritesCountProvider = Provider<int>((ref) {
  final favorites = ref.watch(favoritesViewModelProvider);
  return favorites.length;
});

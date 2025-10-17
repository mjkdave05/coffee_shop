import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';

// Provider for current user
final currentUserProvider = StateNotifierProvider<UserNotifier, UserModel>((ref) {
  return UserNotifier();
});

// For now, we're not implementing favorites in this simplified version
// but keeping the structure for future enhancements

class UserNotifier extends StateNotifier<UserModel> {
  UserNotifier() : super(_defaultUser);

  // Update user profile
  void updateProfile({
    String? name,
    String? email,
    String? avatar,
  }) {
    state = state.copyWith(
      name: name,
      email: email,
      avatar: avatar,
    );
  }

  // Login user (for future auth implementation)
  void login(UserModel user) {
    state = user;
  }

  // Logout user
  void logout() {
    state = _defaultUser;
  }
}

// Default user (guest)
final UserModel _defaultUser = UserModel(
  id: 'guest',
  name: 'Guest User',
  email: 'guest@brewcafe.com',
);
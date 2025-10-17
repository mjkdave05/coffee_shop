import 'package:flutter_riverpod/flutter_riverpod.dart';

export 'cart_provider.dart';
export 'coffee_provider.dart';
export 'user_provider.dart';

// Simple greeting provider
final greetingProvider = Provider<String>((ref) {
  final now = DateTime.now();
  final hour = now.hour;

  if (hour < 12) {
    return 'Good morning';
  } else if (hour < 17) {
    return 'Good afternoon';
  } else {
    return 'Good evening';
  }
});
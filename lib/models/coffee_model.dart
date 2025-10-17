enum CoffeeSize { small, medium, large }

enum CoffeeCategory { espresso, latte, cappuccino, pastry }

class CoffeeModel {
  final String id;
  final String name;
  final String description;
  final String image;
  final double price;
  final CoffeeCategory category;
  final double rating;

  const CoffeeModel({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.price,
    required this.category,
    required this.rating,
  });

  double getPriceForSize(CoffeeSize size) {
    final multipliers = {
      CoffeeSize.small: 1.0,
      CoffeeSize.medium: 1.15,
      CoffeeSize.large: 1.3,
    };
    return price * multipliers[size]!;
  }

  String get categoryName => switch (category) {
        CoffeeCategory.espresso => 'Espresso',
        CoffeeCategory.latte => 'Latte',
        CoffeeCategory.cappuccino => 'Cappuccino',
        CoffeeCategory.pastry => 'Pastries',
      };

  CoffeeModel copyWith({
    String? id,
    String? name,
    String? description,
    String? image,
    double? price,
    CoffeeCategory? category,
    double? rating,
  }) {
    return CoffeeModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      image: image ?? this.image,
      price: price ?? this.price,
      category: category ?? this.category,
      rating: rating ?? this.rating,
    );
  }

  @override
  String toString() => 'CoffeeModel(id: $id, name: $name, price: \$${price.toStringAsFixed(2)})';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CoffeeModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
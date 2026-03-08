enum FoodCategory { dairy, produce, meat, bakery, beverages, snacks, condiments, frozen, grains, pantry }

enum ExpiryStatus { fresh, expiringSoon, expired }

extension FoodCategoryExt on FoodCategory {
  String get label {
    switch (this) {
      case FoodCategory.dairy: return 'Dairy';
      case FoodCategory.produce: return 'Produce';
      case FoodCategory.meat: return 'Meat';
      case FoodCategory.bakery: return 'Bakery';
      case FoodCategory.beverages: return 'Beverages';
      case FoodCategory.snacks: return 'Snacks';
      case FoodCategory.condiments: return 'Condiments';
      case FoodCategory.frozen: return 'Frozen';
      case FoodCategory.grains: return 'Grains';
      case FoodCategory.pantry: return 'Pantry';
    }
  }

  String get emoji {
    switch (this) {
      case FoodCategory.dairy: return '🥛';
      case FoodCategory.produce: return '🥦';
      case FoodCategory.meat: return '🥩';
      case FoodCategory.bakery: return '🍞';
      case FoodCategory.beverages: return '🧃';
      case FoodCategory.snacks: return '🍿';
      case FoodCategory.condiments: return '🧂';
      case FoodCategory.frozen: return '🧊';
      case FoodCategory.grains: return '🌾';
      case FoodCategory.pantry: return '🫙';
    }
  }
}

class PantryItem {
  final String id;
  final String name;
  final String emoji;
  final FoodCategory category;
  final double quantity;
  final String unit;
  final String expiryDate;
  final double? price;
  bool isLow;
  bool inShoppingList;

  PantryItem({
    required this.id,
    required this.name,
    required this.emoji,
    required this.category,
    required this.quantity,
    required this.unit,
    required this.expiryDate,
    this.price,
    this.isLow = false,
    this.inShoppingList = false,
  });

  ExpiryStatus get expiryStatus {
    try {
      final parts = expiryDate.split('-');
      if (parts.length != 3) return ExpiryStatus.fresh;
      final date = DateTime(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]));
      final diff = date.difference(DateTime.now()).inDays;
      if (diff < 0) return ExpiryStatus.expired;
      if (diff <= 3) return ExpiryStatus.expiringSoon;
      return ExpiryStatus.fresh;
    } catch (_) {
      return ExpiryStatus.fresh;
    }
  }
}

class ShoppingItem {
  final String id;
  final String name;
  final String emoji;
  final String quantity;
  final FoodCategory category;
  bool isChecked;

  ShoppingItem({
    required this.id,
    required this.name,
    required this.emoji,
    required this.quantity,
    required this.category,
    this.isChecked = false,
  });
}

class Recipe {
  final String id;
  final String name;
  final String emoji;
  final int cookTime;
  final int servings;
  final List<String> ingredients;
  final String difficulty;

  const Recipe({
    required this.id,
    required this.name,
    required this.emoji,
    required this.cookTime,
    required this.servings,
    required this.ingredients,
    required this.difficulty,
  });

  int get matchCount => ingredients.length;
}

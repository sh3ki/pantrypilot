import 'package:flutter/material.dart';
import '../models/pantry_model.dart';

class PantryData {
  PantryData._();

  static final List<PantryItem> pantryItems = [
    PantryItem(id: 'p1', name: 'Whole Milk', icon: Icons.water_drop_rounded, category: FoodCategory.dairy, quantity: 1, unit: 'gallon', expiryDate: '2025-07-12', price: 4.99),
    PantryItem(id: 'p2', name: 'Cheddar Cheese', icon: Icons.lunch_dining_rounded, category: FoodCategory.dairy, quantity: 0.5, unit: 'lb', expiryDate: '2025-07-20', price: 5.49, isLow: true),
    PantryItem(id: 'p3', name: 'Greek Yogurt', icon: Icons.breakfast_dining_rounded, category: FoodCategory.dairy, quantity: 2, unit: 'cups', expiryDate: '2025-07-08', price: 3.99),
    PantryItem(id: 'p4', name: 'Broccoli', icon: Icons.eco_rounded, category: FoodCategory.produce, quantity: 1, unit: 'head', expiryDate: '2025-07-10', price: 1.99),
    PantryItem(id: 'p5', name: 'Spinach', icon: Icons.grass_rounded, category: FoodCategory.produce, quantity: 1, unit: 'bag', expiryDate: '2025-07-09', price: 2.49),
    PantryItem(id: 'p6', name: 'Cherry Tomatoes', icon: Icons.filter_vintage_rounded, category: FoodCategory.produce, quantity: 1, unit: 'pint', expiryDate: '2025-07-14', price: 3.29),
    PantryItem(id: 'p7', name: 'Chicken Breast', icon: Icons.restaurant_rounded, category: FoodCategory.meat, quantity: 2, unit: 'lbs', expiryDate: '2025-07-08', price: 8.99),
    PantryItem(id: 'p8', name: 'Ground Beef', icon: Icons.set_meal_rounded, category: FoodCategory.meat, quantity: 1, unit: 'lb', expiryDate: '2025-07-09', price: 6.49, isLow: true),
    PantryItem(id: 'p9', name: 'Sourdough Bread', icon: Icons.bakery_dining_rounded, category: FoodCategory.bakery, quantity: 1, unit: 'loaf', expiryDate: '2025-07-11', price: 4.99),
    PantryItem(id: 'p10', name: 'Orange Juice', icon: Icons.local_cafe_rounded, category: FoodCategory.beverages, quantity: 1, unit: 'carton', expiryDate: '2025-07-18', price: 3.99),
    PantryItem(id: 'p11', name: 'Sparkling Water', icon: Icons.water_rounded, category: FoodCategory.beverages, quantity: 12, unit: 'cans', expiryDate: '2026-01-01', price: 9.99),
    PantryItem(id: 'p12', name: 'Granola Bars', icon: Icons.cookie_rounded, category: FoodCategory.snacks, quantity: 6, unit: 'bars', expiryDate: '2025-10-15', price: 5.49),
    PantryItem(id: 'p13', name: 'Olive Oil', icon: Icons.science_rounded, category: FoodCategory.condiments, quantity: 0.75, unit: 'bottle', expiryDate: '2026-06-01', price: 12.99, isLow: true),
    PantryItem(id: 'p14', name: 'Soy Sauce', icon: Icons.liquor_rounded, category: FoodCategory.condiments, quantity: 0.5, unit: 'bottle', expiryDate: '2026-03-01', price: 4.29),
    PantryItem(id: 'p15', name: 'Frozen Pizza', icon: Icons.ac_unit_rounded, category: FoodCategory.frozen, quantity: 2, unit: 'boxes', expiryDate: '2025-12-01', price: 7.99),
    PantryItem(id: 'p16', name: 'Jasmine Rice', icon: Icons.rice_bowl_rounded, category: FoodCategory.grains, quantity: 5, unit: 'lbs', expiryDate: '2026-04-01', price: 7.49),
    PantryItem(id: 'p17', name: 'Penne Pasta', icon: Icons.dinner_dining_rounded, category: FoodCategory.grains, quantity: 2, unit: 'boxes', expiryDate: '2026-02-01', price: 2.99),
    PantryItem(id: 'p18', name: 'Black Beans', icon: Icons.inventory_2_rounded, category: FoodCategory.pantry, quantity: 3, unit: 'cans', expiryDate: '2026-08-01', price: 4.49),
    PantryItem(id: 'p19', name: 'Chicken Broth', icon: Icons.soup_kitchen_rounded, category: FoodCategory.pantry, quantity: 2, unit: 'cartons', expiryDate: '2025-11-01', price: 5.99),
    PantryItem(id: 'p20', name: 'Eggs', icon: Icons.egg_rounded, category: FoodCategory.dairy, quantity: 8, unit: 'eggs', expiryDate: '2025-07-22', price: 3.99),
  ];

  static final List<ShoppingItem> shoppingList = [
    ShoppingItem(id: 's1', name: 'Almond Milk', icon: Icons.water_drop_rounded, quantity: '1 carton', category: FoodCategory.dairy),
    ShoppingItem(id: 's2', name: 'Avocados', icon: Icons.eco_rounded, quantity: '3 pieces', category: FoodCategory.produce),
    ShoppingItem(id: 's3', name: 'Salmon Fillet', icon: Icons.set_meal_rounded, quantity: '1 lb', category: FoodCategory.meat),
    ShoppingItem(id: 's4', name: 'Bagels', icon: Icons.bakery_dining_rounded, quantity: '6-pack', category: FoodCategory.bakery),
    ShoppingItem(id: 's5', name: 'Green Tea', icon: Icons.local_cafe_rounded, quantity: '1 box', category: FoodCategory.beverages),
    ShoppingItem(id: 's6', name: 'Almonds', icon: Icons.cookie_rounded, quantity: '1 bag', category: FoodCategory.snacks),
    ShoppingItem(id: 's7', name: 'Garlic', icon: Icons.eco_rounded, quantity: '1 bulb', category: FoodCategory.produce, isChecked: true),
    ShoppingItem(id: 's8', name: 'Butter', icon: Icons.water_drop_rounded, quantity: '1 stick', category: FoodCategory.dairy, isChecked: true),
  ];

  static final List<Recipe> recipes = [
    Recipe(id: 'r1', name: 'Chicken Stir Fry', icon: Icons.restaurant_rounded, cookTime: 25, servings: 4, difficulty: 'Easy', ingredients: ['Chicken Breast', 'Broccoli', 'Soy Sauce', 'Jasmine Rice', 'Olive Oil']),
    Recipe(id: 'r2', name: 'Greek Yogurt Bowl', icon: Icons.breakfast_dining_rounded, cookTime: 5, servings: 1, difficulty: 'Easy', ingredients: ['Greek Yogurt', 'Granola Bars', 'Cherry Tomatoes']),
    Recipe(id: 'r3', name: 'Pasta Bolognese', icon: Icons.dinner_dining_rounded, cookTime: 40, servings: 4, difficulty: 'Medium', ingredients: ['Penne Pasta', 'Ground Beef', 'Olive Oil', 'Chicken Broth']),
    Recipe(id: 'r4', name: 'Black Bean Tacos', icon: Icons.lunch_dining_rounded, cookTime: 20, servings: 3, difficulty: 'Easy', ingredients: ['Black Beans', 'Cherry Tomatoes', 'Spinach', 'Soy Sauce']),
    Recipe(id: 'r5', name: 'Veggie Rice Bowl', icon: Icons.rice_bowl_rounded, cookTime: 30, servings: 2, difficulty: 'Easy', ingredients: ['Jasmine Rice', 'Broccoli', 'Spinach', 'Soy Sauce', 'Olive Oil']),
  ];

  static const List<String> categoryFilters = ['All', 'Dairy', 'Produce', 'Meat', 'Bakery', 'Beverages', 'Snacks', 'Condiments', 'Frozen', 'Grains', 'Pantry'];

  static void addPantryItem({
    required String name,
    required FoodCategory category,
    required double quantity,
    required String unit,
    required String expiryDate,
    double? price,
  }) {
    pantryItems.insert(
      0,
      PantryItem(
        id: 'p${DateTime.now().microsecondsSinceEpoch}',
        name: name,
        icon: category.icon,
        category: category,
        quantity: quantity,
        unit: unit,
        expiryDate: expiryDate,
        price: price,
      ),
    );
  }
}

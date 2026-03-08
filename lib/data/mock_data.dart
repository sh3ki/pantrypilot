import '../models/pantry_model.dart';

class MockData {
  MockData._();

  static List<PantryItem> get pantryItems => [
    PantryItem(id: 'p1', name: 'Whole Milk', emoji: '🥛', category: FoodCategory.dairy, quantity: 1, unit: 'gallon', expiryDate: '2025-07-12', price: 4.99),
    PantryItem(id: 'p2', name: 'Cheddar Cheese', emoji: '🧀', category: FoodCategory.dairy, quantity: 0.5, unit: 'lb', expiryDate: '2025-07-20', price: 5.49, isLow: true),
    PantryItem(id: 'p3', name: 'Greek Yogurt', emoji: '🍶', category: FoodCategory.dairy, quantity: 2, unit: 'cups', expiryDate: '2025-07-08', price: 3.99),
    PantryItem(id: 'p4', name: 'Broccoli', emoji: '🥦', category: FoodCategory.produce, quantity: 1, unit: 'head', expiryDate: '2025-07-10', price: 1.99),
    PantryItem(id: 'p5', name: 'Spinach', emoji: '🥬', category: FoodCategory.produce, quantity: 1, unit: 'bag', expiryDate: '2025-07-09', price: 2.49),
    PantryItem(id: 'p6', name: 'Cherry Tomatoes', emoji: '🍅', category: FoodCategory.produce, quantity: 1, unit: 'pint', expiryDate: '2025-07-14', price: 3.29),
    PantryItem(id: 'p7', name: 'Chicken Breast', emoji: '🍗', category: FoodCategory.meat, quantity: 2, unit: 'lbs', expiryDate: '2025-07-08', price: 8.99),
    PantryItem(id: 'p8', name: 'Ground Beef', emoji: '🥩', category: FoodCategory.meat, quantity: 1, unit: 'lb', expiryDate: '2025-07-09', price: 6.49, isLow: true),
    PantryItem(id: 'p9', name: 'Sourdough Bread', emoji: '🍞', category: FoodCategory.bakery, quantity: 1, unit: 'loaf', expiryDate: '2025-07-11', price: 4.99),
    PantryItem(id: 'p10', name: 'Orange Juice', emoji: '🍊', category: FoodCategory.beverages, quantity: 1, unit: 'carton', expiryDate: '2025-07-18', price: 3.99),
    PantryItem(id: 'p11', name: 'Sparkling Water', emoji: '💧', category: FoodCategory.beverages, quantity: 12, unit: 'cans', expiryDate: '2026-01-01', price: 9.99),
    PantryItem(id: 'p12', name: 'Granola Bars', emoji: '🍫', category: FoodCategory.snacks, quantity: 6, unit: 'bars', expiryDate: '2025-10-15', price: 5.49),
    PantryItem(id: 'p13', name: 'Olive Oil', emoji: '🫒', category: FoodCategory.condiments, quantity: 0.75, unit: 'bottle', expiryDate: '2026-06-01', price: 12.99, isLow: true),
    PantryItem(id: 'p14', name: 'Soy Sauce', emoji: '🧂', category: FoodCategory.condiments, quantity: 0.5, unit: 'bottle', expiryDate: '2026-03-01', price: 4.29),
    PantryItem(id: 'p15', name: 'Frozen Pizza', emoji: '🍕', category: FoodCategory.frozen, quantity: 2, unit: 'boxes', expiryDate: '2025-12-01', price: 7.99),
    PantryItem(id: 'p16', name: 'Jasmine Rice', emoji: '🍚', category: FoodCategory.grains, quantity: 5, unit: 'lbs', expiryDate: '2026-04-01', price: 7.49),
    PantryItem(id: 'p17', name: 'Penne Pasta', emoji: '🍝', category: FoodCategory.grains, quantity: 2, unit: 'boxes', expiryDate: '2026-02-01', price: 2.99),
    PantryItem(id: 'p18', name: 'Black Beans', emoji: '🫘', category: FoodCategory.pantry, quantity: 3, unit: 'cans', expiryDate: '2026-08-01', price: 4.49),
    PantryItem(id: 'p19', name: 'Chicken Broth', emoji: '🍵', category: FoodCategory.pantry, quantity: 2, unit: 'cartons', expiryDate: '2025-11-01', price: 5.99),
    PantryItem(id: 'p20', name: 'Eggs', emoji: '🥚', category: FoodCategory.dairy, quantity: 8, unit: 'eggs', expiryDate: '2025-07-22', price: 3.99),
  ];

  static List<ShoppingItem> get shoppingList => [
    ShoppingItem(id: 's1', name: 'Almond Milk', emoji: '🥛', quantity: '1 carton', category: FoodCategory.dairy),
    ShoppingItem(id: 's2', name: 'Avocados', emoji: '🥑', quantity: '3 pieces', category: FoodCategory.produce),
    ShoppingItem(id: 's3', name: 'Salmon Fillet', emoji: '🐟', quantity: '1 lb', category: FoodCategory.meat),
    ShoppingItem(id: 's4', name: 'Bagels', emoji: '🥯', quantity: '6-pack', category: FoodCategory.bakery),
    ShoppingItem(id: 's5', name: 'Green Tea', emoji: '🍵', quantity: '1 box', category: FoodCategory.beverages),
    ShoppingItem(id: 's6', name: 'Almonds', emoji: '🌰', quantity: '1 bag', category: FoodCategory.snacks),
    ShoppingItem(id: 's7', name: 'Garlic', emoji: '🧄', quantity: '1 bulb', category: FoodCategory.produce, isChecked: true),
    ShoppingItem(id: 's8', name: 'Butter', emoji: '🧈', quantity: '1 stick', category: FoodCategory.dairy, isChecked: true),
  ];

  static const List<Recipe> recipes = [
    Recipe(id: 'r1', name: 'Chicken Stir Fry', emoji: '🍳', cookTime: 25, servings: 4, difficulty: 'Easy', ingredients: ['Chicken Breast', 'Broccoli', 'Soy Sauce', 'Jasmine Rice', 'Olive Oil']),
    Recipe(id: 'r2', name: 'Greek Yogurt Bowl', emoji: '🥣', cookTime: 5, servings: 1, difficulty: 'Easy', ingredients: ['Greek Yogurt', 'Granola Bars', 'Cherry Tomatoes']),
    Recipe(id: 'r3', name: 'Pasta Bolognese', emoji: '🍝', cookTime: 40, servings: 4, difficulty: 'Medium', ingredients: ['Penne Pasta', 'Ground Beef', 'Olive Oil', 'Chicken Broth']),
    Recipe(id: 'r4', name: 'Black Bean Tacos', emoji: '🌮', cookTime: 20, servings: 3, difficulty: 'Easy', ingredients: ['Black Beans', 'Cherry Tomatoes', 'Spinach', 'Soy Sauce']),
    Recipe(id: 'r5', name: 'Veggie Rice Bowl', emoji: '🥗', cookTime: 30, servings: 2, difficulty: 'Easy', ingredients: ['Jasmine Rice', 'Broccoli', 'Spinach', 'Soy Sauce', 'Olive Oil']),
  ];

  static const List<String> categoryFilters = ['All', 'Dairy', 'Produce', 'Meat', 'Bakery', 'Beverages', 'Snacks', 'Condiments', 'Frozen', 'Grains', 'Pantry'];
}

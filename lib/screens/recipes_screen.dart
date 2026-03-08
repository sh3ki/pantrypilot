import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/pantry_model.dart';

class RecipesScreen extends StatelessWidget {
  const RecipesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final recipes = MockData.recipes;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipes', style: TextStyle(fontWeight: FontWeight.w800)),
        centerTitle: false,
        flexibleSpace: Container(decoration: BoxDecoration(gradient: AppTheme.heroGradient)),
        foregroundColor: Colors.white,
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(gradient: AppTheme.amberGradient, borderRadius: BorderRadius.circular(16)),
          child: Row(children: [
            const Text('🍳', style: TextStyle(fontSize: 40)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Cook What You Have', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
              const SizedBox(height: 2),
              Text('${recipes.length} recipes match your pantry!', style: const TextStyle(color: Colors.white70, fontSize: 13)),
            ])),
          ]),
        ),
        const SizedBox(height: 16),
        ...recipes.map((r) => _RecipeCard(recipe: r)),
        const SizedBox(height: 80),
      ]),
    );
  }
}

class _RecipeCard extends StatelessWidget {
  final Recipe recipe;
  const _RecipeCard({required this.recipe});

  Color _diffColor() {
    switch (recipe.difficulty) {
      case 'Easy': return AppTheme.primary;
      case 'Medium': return AppTheme.secondary;
      default: return AppTheme.accent;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _diffColor();
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          height: 100,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [AppTheme.primary.withOpacity(0.12), AppTheme.secondary.withOpacity(0.12)]),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Center(child: Text(recipe.emoji, style: const TextStyle(fontSize: 56))),
        ),
        Padding(
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(recipe.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Text(recipe.difficulty, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w700)),
              ),
            ]),
            const SizedBox(height: 8),
            Row(children: [
              _Chip(Icons.timer_outlined, '${recipe.cookTime} min'),
              const SizedBox(width: 10),
              _Chip(Icons.people_outline, '${recipe.servings} servings'),
              const SizedBox(width: 10),
              _Chip(Icons.check_circle_outline, '${recipe.matchCount} items'),
            ]),
            const SizedBox(height: 10),
            Wrap(spacing: 6, runSpacing: 4, children: recipe.ingredients.map((ing) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: AppTheme.surface, borderRadius: BorderRadius.circular(8)),
              child: Text(ing, style: TextStyle(fontSize: 11, color: Colors.grey.shade700)),
            )).toList()),
          ]),
        ),
      ]),
    );
  }
}

class _Chip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Chip(this.icon, this.label);

  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, size: 14, color: Colors.grey.shade500),
    const SizedBox(width: 3),
    Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
  ]);
}

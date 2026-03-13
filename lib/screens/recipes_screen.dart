import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/pantry_data.dart';
import '../models/pantry_model.dart';

class RecipesScreen extends StatelessWidget {
  const RecipesScreen({super.key});

  static const String _heroImage =
    'https://images.unsplash.com/photo-1498837167922-ddd27525d352?auto=format&fit=crop&w=900&q=80';

  static const Map<String, String> _recipeImages = {
  'Chicken Stir Fry':
    'https://images.unsplash.com/photo-1512058564366-18510be2db19?auto=format&fit=crop&w=1200&q=80',
  'Greek Yogurt Bowl':
    'https://images.unsplash.com/photo-1488477181946-6428a0291777?auto=format&fit=crop&w=1200&q=80',
  'Pasta Bolognese':
    'https://images.unsplash.com/photo-1551183053-bf91a1d81141?auto=format&fit=crop&w=1200&q=80',
  'Black Bean Tacos':
    'https://images.unsplash.com/photo-1565299585323-38d6b0865b47?auto=format&fit=crop&w=1200&q=80',
  'Veggie Rice Bowl':
    'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=1200&q=80',
  };

  @override
  Widget build(BuildContext context) {
    final recipes = PantryData.recipes;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipes'),
        centerTitle: false,
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: AppTheme.accent, borderRadius: BorderRadius.circular(16)),
          child: Row(children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.network(
                _heroImage,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 56,
                  height: 56,
                  color: Colors.white.withOpacity(0.2),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Cook What You Have', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
              const SizedBox(height: 2),
              Text('${recipes.length} recipes match your pantry!', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13)),
            ])),
          ]),
        ),
        const SizedBox(height: 16),
        ...recipes.map((r) => _RecipeCard(recipe: r, imageUrl: _recipeImages[r.name])),
        const SizedBox(height: 80),
      ]),
    );
  }
}

class _RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final String? imageUrl;
  const _RecipeCard({required this.recipe, this.imageUrl});

  Color _diffColor() {
    switch (recipe.difficulty) {
      case 'Easy': return AppTheme.secondary;
      case 'Medium': return AppTheme.accent;
      default: return AppTheme.warning;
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
            color: AppTheme.primary.withOpacity(0.08),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              imageUrl ?? 'https://images.unsplash.com/photo-1543353071-087092ec393a?auto=format&fit=crop&w=1200&q=80',
              width: double.infinity,
              height: 100,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: AppTheme.primary.withOpacity(0.12),
                child: Center(child: Icon(recipe.icon, size: 42, color: AppTheme.primary)),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(recipe.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textPrimary))),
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
              _Chip(Icons.people_outline_rounded, '${recipe.servings} servings'),
              const SizedBox(width: 10),
              _Chip(Icons.check_circle_outline_rounded, '${recipe.matchCount} items'),
            ]),
            const SizedBox(height: 10),
            Wrap(spacing: 6, runSpacing: 4, children: recipe.ingredients.map((ing) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: AppTheme.surface, borderRadius: BorderRadius.circular(8)),
              child: Text(ing, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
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
    Icon(icon, size: 14, color: AppTheme.textSecondary),
    const SizedBox(width: 3),
    Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
  ]);
}

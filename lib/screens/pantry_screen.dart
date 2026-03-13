import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/pantry_data.dart';
import '../models/pantry_model.dart';
import '../widgets/app_logo.dart';

class PantryScreen extends StatefulWidget {
  const PantryScreen({super.key});
  @override
  State<PantryScreen> createState() => _PantryScreenState();
}

class _PantryScreenState extends State<PantryScreen> {
  String _selectedCategory = 'All';
  String _query = '';

  List<PantryItem> get _filtered {
    return PantryData.pantryItems.where((item) {
      final matchCat = _selectedCategory == 'All' || item.category.label == _selectedCategory;
      final matchQuery = _query.isEmpty || item.name.toLowerCase().contains(_query.toLowerCase());
      return matchCat && matchQuery;
    }).toList();
  }

  int get _expiringCount => PantryData.pantryItems.where((i) => i.expiryStatus != ExpiryStatus.fresh).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          pinned: true,
          expandedHeight: 140,
          backgroundColor: AppTheme.primary,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              color: AppTheme.primary,
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                Row(children: [
                  const AppLogo(size: 20, light: true),
                  const Spacer(),
                  if (_expiringCount > 0) Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: AppTheme.accent, borderRadius: BorderRadius.circular(16)),
                    child: Text('$_expiringCount expiring!', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)),
                  ),
                ]),
                const SizedBox(height: 8),
                TextField(
                  onChanged: (v) => setState(() => _query = v),
                  decoration: InputDecoration(
                    hintText: 'Search pantry...',
                    prefixIcon: const Icon(Icons.search_rounded, size: 20),
                    filled: true, fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
              ]),
            ),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(
          height: 52,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            itemCount: PantryData.categoryFilters.length,
            itemBuilder: (_, i) {
              final cat = PantryData.categoryFilters[i];
              final active = cat == _selectedCategory;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => setState(() => _selectedCategory = cat),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    decoration: BoxDecoration(
                      color: active ? AppTheme.primary : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: AppTheme.softShadow,
                    ),
                    child: Center(child: Text(cat, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: active ? Colors.white : AppTheme.textSecondary))),
                  ),
                ),
              );
            },
          ),
        )),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
          sliver: SliverList(delegate: SliverChildBuilderDelegate(
            (_, i) => PantryItemTile(item: _filtered[i]),
            childCount: _filtered.length,
          )),
        ),
      ]),
    );
  }
}

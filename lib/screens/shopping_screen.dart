import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/pantry_data.dart';
import '../models/pantry_model.dart';

class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});
  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
  late List<ShoppingItem> _items;

  @override
  void initState() {
    super.initState();
    _items = List.from(PantryData.shoppingList);
  }

  int get _checkedCount => _items.where((i) => i.isChecked).length;

  Map<String, List<ShoppingItem>> get _grouped {
    final map = <String, List<ShoppingItem>>{};
    for (final item in _items) {
      map.putIfAbsent(item.category.label, () => []).add(item);
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    final grouped = _grouped;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping List'),
        centerTitle: false,
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(child: Text('$_checkedCount/${_items.length}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700))),
          ),
        ],
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: _items.isEmpty ? 0 : _checkedCount / _items.length,
              minHeight: 10,
              backgroundColor: AppTheme.primary.withOpacity(0.15),
              color: AppTheme.primary,
            ),
          ),
        ),
        Expanded(child: ListView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 80), children: [
          ...grouped.entries.map((entry) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8, top: 4),
              child: Row(children: [
                Icon(FoodCategory.values.firstWhere((c) => c.label == entry.key, orElse: () => FoodCategory.pantry).icon, color: AppTheme.primary, size: 18),
                const SizedBox(width: 6),
                Text(entry.key, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: AppTheme.textPrimary)),
              ]),
            ),
            ...entry.value.map((item) => _ShoppingTile(
              item: item,
              onToggle: () => setState(() {
                final idx = _items.indexWhere((i) => i.id == item.id);
                if (idx >= 0) _items[idx].isChecked = !_items[idx].isChecked;
              }),
            )),
          ])),
        ])),
      ]),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Item', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
    );
  }
}

class _ShoppingTile extends StatelessWidget {
  final ShoppingItem item;
  final VoidCallback onToggle;
  const _ShoppingTile({required this.item, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: AppTheme.softShadow),
      child: ListTile(
        leading: GestureDetector(
          onTap: onToggle,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 28, height: 28,
            decoration: BoxDecoration(
              color: item.isChecked ? AppTheme.primary : Colors.transparent,
              border: Border.all(color: item.isChecked ? AppTheme.primary : AppTheme.textSecondary, width: 2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: item.isChecked ? const Icon(Icons.check_rounded, color: Colors.white, size: 18) : null,
          ),
        ),
        title: Text(item.name, style: TextStyle(fontWeight: FontWeight.w700, decoration: item.isChecked ? TextDecoration.lineThrough : null, color: item.isChecked ? AppTheme.textSecondary : AppTheme.textPrimary)),
        subtitle: Row(children: [
          Icon(item.icon, size: 14, color: AppTheme.textSecondary),
          const SizedBox(width: 4),
          Text(item.quantity, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
        ]),
        trailing: IconButton(icon: const Icon(Icons.delete_outline_rounded, color: AppTheme.textSecondary, size: 20), onPressed: () {}),
      ),
    );
  }
}

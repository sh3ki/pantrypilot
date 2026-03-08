import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../widgets/app_logo.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = MockData.pantryItems;
    final shopping = MockData.shoppingList;
    final recipes = MockData.recipes;

    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 200,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: BoxDecoration(gradient: AppTheme.heroGradient),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const SizedBox(height: 40),
                Container(
                  width: 80, height: 80,
                  decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: AppTheme.cardShadow),
                  child: const Center(child: Text('👩‍🍳', style: TextStyle(fontSize: 40))),
                ),
                const SizedBox(height: 8),
                const Text('Sam Kitchen', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                const Text('Home Chef', style: TextStyle(color: Colors.white70, fontSize: 14)),
              ]),
            ),
          ),
          title: const AppLogo(size: 18, light: true),
          foregroundColor: Colors.white,
        ),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            _StatsRow(pantry: items.length, shopping: shopping.length, recipes: recipes.length),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(gradient: AppTheme.amberGradient, borderRadius: BorderRadius.circular(16)),
              child: Row(children: [
                const Text('🏆', style: TextStyle(fontSize: 36)),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Zero-Waste Streak!', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w800)),
                  const Text('6 days without waste. Keep it up!', style: TextStyle(color: Colors.white70, fontSize: 13)),
                ])),
              ]),
            ),
            const SizedBox(height: 20),
            const Align(alignment: Alignment.centerLeft, child: Text('Preferences', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800))),
            const SizedBox(height: 12),
            _SettingsTile(icon: Icons.notifications_outlined, label: 'Expiry Alerts', trailing: Switch(value: true, onChanged: (_) {}, activeColor: AppTheme.primary)),
            _SettingsTile(icon: Icons.restaurant_menu_outlined, label: 'Recipe Suggestions', trailing: Switch(value: true, onChanged: (_) {}, activeColor: AppTheme.primary)),
            _SettingsTile(icon: Icons.shopping_cart_outlined, label: 'Auto-Shopping List', trailing: Switch(value: false, onChanged: (_) {}, activeColor: AppTheme.primary)),
            const SizedBox(height: 20),
            const Align(alignment: Alignment.centerLeft, child: Text('Account', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800))),
            const SizedBox(height: 12),
            _MenuItem(icon: Icons.edit_outlined, label: 'Edit Profile', color: AppTheme.primary),
            _MenuItem(icon: Icons.family_restroom, label: 'Household Members', color: AppTheme.primary),
            _MenuItem(icon: Icons.bar_chart_outlined, label: 'Detailed Reports', color: AppTheme.primary),
            _MenuItem(icon: Icons.help_outline, label: 'Help & Support', color: AppTheme.primary),
            _MenuItem(icon: Icons.logout, label: 'Log Out', color: Colors.red.shade600),
            const SizedBox(height: 80),
          ]),
        )),
      ]),
    );
  }
}

class _StatsRow extends StatelessWidget {
  final int pantry, shopping, recipes;
  const _StatsRow({required this.pantry, required this.shopping, required this.recipes});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
    child: Row(children: [
      _Stat('$pantry', 'Items'),
      Container(width: 1, height: 36, color: Colors.grey.shade200),
      _Stat('$shopping', 'Shopping'),
      Container(width: 1, height: 36, color: Colors.grey.shade200),
      _Stat('$recipes', 'Recipes'),
    ]),
  );
}

class _Stat extends StatelessWidget {
  final String value, label;
  const _Stat(this.value, this.label);

  @override
  Widget build(BuildContext context) => Expanded(child: Column(children: [
    Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.primary)),
    Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
  ]));
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget trailing;
  const _SettingsTile({required this.icon, required this.label, required this.trailing});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: AppTheme.softShadow),
    child: Row(children: [
      Icon(icon, color: AppTheme.primary, size: 22),
      const SizedBox(width: 12),
      Expanded(child: Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600))),
      trailing,
    ]),
  );
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _MenuItem({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: AppTheme.softShadow),
    child: ListTile(leading: Icon(icon, color: color), title: Text(label, style: TextStyle(fontWeight: FontWeight.w600, color: color == Colors.red.shade600 ? Colors.red.shade600 : Colors.black87)), trailing: Icon(Icons.chevron_right, color: Colors.grey.shade400)),
  );
}

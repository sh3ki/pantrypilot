import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../theme/app_theme.dart';
import '../data/pantry_data.dart';
import '../widgets/app_logo.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final Future<ChefProfile> _chefProfileFuture;

  @override
  void initState() {
    super.initState();
    _chefProfileFuture = _fetchChefProfile();
  }

  Future<ChefProfile> _fetchChefProfile() async {
    const fallback = ChefProfile(
      name: 'Alex Mercer',
      title: 'Home Chef',
      location: 'Seattle, US',
      imageUrl:
          'https://images.unsplash.com/photo-1542909168-82c3e7fdca5c?auto=format&fit=crop&w=500&q=80',
    );

    try {
      final uri = Uri.parse(
        'https://randomuser.me/api/?inc=name,picture,location&nat=us,fr,it,es',
      );
      final response = await http.get(uri).timeout(const Duration(seconds: 8));
      if (response.statusCode != 200) return fallback;

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final results = data['results'] as List<dynamic>?;
      if (results == null || results.isEmpty) return fallback;

      final user = results.first as Map<String, dynamic>;
      final name = user['name'] as Map<String, dynamic>?;
      final location = user['location'] as Map<String, dynamic>?;
      final picture = user['picture'] as Map<String, dynamic>?;

      final fullName =
          '${name?['first'] ?? 'Chef'} ${name?['last'] ?? 'User'}'.trim();
      final city = location?['city']?.toString() ?? 'Unknown City';
      final country = location?['country']?.toString() ?? 'Unknown Country';
      final imageUrl = picture?['large']?.toString() ?? fallback.imageUrl;

      return ChefProfile(
        name: fullName,
        title: 'Random Chef Profile',
        location: '$city, $country',
        imageUrl: imageUrl,
      );
    } catch (_) {
      return fallback;
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = PantryData.pantryItems;
    final shopping = PantryData.shoppingList;
    final recipes = PantryData.recipes;

    return FutureBuilder<ChefProfile>(
      future: _chefProfileFuture,
      builder: (context, snapshot) {
        final profile = snapshot.data;

        return Scaffold(
          body: CustomScrollView(slivers: [
            SliverAppBar(
              expandedHeight: 220,
              pinned: true,
              backgroundColor: AppTheme.primary,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  color: AppTheme.primary,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 44),
                      CircleAvatar(
                        radius: 44,
                        backgroundColor: Colors.white,
                        child: ClipOval(
                          child: Image.network(
                            profile?.imageUrl ??
                                'https://images.unsplash.com/photo-1542909168-82c3e7fdca5c?auto=format&fit=crop&w=500&q=80',
                            width: 82,
                            height: 82,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(
                              Icons.person,
                              size: 42,
                              color: AppTheme.primary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        profile?.name ?? 'Loading chef profile...',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        profile?.title ?? 'Random Chef Profile',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.78),
                          fontSize: 14,
                        ),
                      ),
                      if (profile != null)
                        Text(
                          profile.location,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              title: const AppLogo(size: 18, light: true),
              foregroundColor: Colors.white,
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(children: [
                  _StatsRow(
                    pantry: items.length,
                    shopping: shopping.length,
                    recipes: recipes.length,
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.accent,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.emoji_events_rounded,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Zero-Waste Streak!',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              '6 days without waste. Keep it up!',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 20),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Preferences',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _SettingsTile(
                    icon: Icons.notifications_outlined,
                    label: 'Expiry Alerts',
                    trailing: Switch(
                      value: true,
                      onChanged: (_) {},
                      activeColor: AppTheme.primary,
                    ),
                  ),
                  _SettingsTile(
                    icon: Icons.restaurant_menu_outlined,
                    label: 'Recipe Suggestions',
                    trailing: Switch(
                      value: true,
                      onChanged: (_) {},
                      activeColor: AppTheme.primary,
                    ),
                  ),
                  _SettingsTile(
                    icon: Icons.shopping_cart_outlined,
                    label: 'Auto-Shopping List',
                    trailing: Switch(
                      value: false,
                      onChanged: (_) {},
                      activeColor: AppTheme.primary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Account',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _MenuItem(
                    icon: Icons.edit_outlined,
                    label: 'Edit Profile',
                    color: AppTheme.primary,
                  ),
                  _MenuItem(
                    icon: Icons.group_outlined,
                    label: 'Household Members',
                    color: AppTheme.primary,
                  ),
                  _MenuItem(
                    icon: Icons.bar_chart_outlined,
                    label: 'Detailed Reports',
                    color: AppTheme.primary,
                  ),
                  _MenuItem(
                    icon: Icons.help_outline_rounded,
                    label: 'Help & Support',
                    color: AppTheme.primary,
                  ),
                  _MenuItem(
                    icon: Icons.logout_rounded,
                    label: 'Log Out',
                    color: AppTheme.warning,
                  ),
                  const SizedBox(height: 80),
                ]),
              ),
            ),
          ]),
        );
      },
    );
  }
}

class ChefProfile {
  final String name;
  final String title;
  final String location;
  final String imageUrl;

  const ChefProfile({
    required this.name,
    required this.title,
    required this.location,
    required this.imageUrl,
  });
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
      Container(width: 1, height: 36, color: AppTheme.surface),
      _Stat('$shopping', 'Shopping'),
      Container(width: 1, height: 36, color: AppTheme.surface),
      _Stat('$recipes', 'Recipes'),
    ]),
  );
}

class _Stat extends StatelessWidget {
  final String value, label;
  const _Stat(this.value, this.label);

  @override
  Widget build(BuildContext context) => Expanded(child: Column(children: [
    Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.primary)),
    Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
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
      Expanded(child: Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.textPrimary))),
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
    child: ListTile(leading: Icon(icon, color: color), title: Text(label, style: TextStyle(fontWeight: FontWeight.w600, color: color == AppTheme.warning ? AppTheme.warning : AppTheme.textPrimary)), trailing: const Icon(Icons.chevron_right_rounded, color: AppTheme.textSecondary)),
  );
}

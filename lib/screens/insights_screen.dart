import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/app_theme.dart';
import '../data/pantry_data.dart';
import '../models/pantry_model.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = PantryData.pantryItems;
    final fresh = items.where((i) => i.expiryStatus == ExpiryStatus.fresh).length;
    final soon = items.where((i) => i.expiryStatus == ExpiryStatus.expiringSoon).length;
    final expired = items.where((i) => i.expiryStatus == ExpiryStatus.expired).length;
    final low = items.where((i) => i.isLow).length;

    final catCounts = <String, int>{};
    for (final item in items) {
      catCounts[item.category.label] = (catCounts[item.category.label] ?? 0) + 1;
    }
    final sortedCats = catCounts.entries.toList()..sort((a, b) => b.value.compareTo(a.value));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Insights'),
        centerTitle: false,
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Row(children: [
          Expanded(child: _StatCard(Icons.eco_rounded, 'Fresh', fresh.toString(), AppTheme.secondary)),
          const SizedBox(width: 10),
          Expanded(child: _StatCard(Icons.warning_amber_rounded, 'Expiring', soon.toString(), AppTheme.accent)),
          const SizedBox(width: 10),
          Expanded(child: _StatCard(Icons.delete_outline_rounded, 'Expired', expired.toString(), AppTheme.warning)),
          const SizedBox(width: 10),
          Expanded(child: _StatCard(Icons.trending_down_rounded, 'Low', low.toString(), const Color(0xFF8E6C88))),
        ]),
        const SizedBox(height: 24),
        const Text('Stock Status', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
        const SizedBox(height: 12),
        Container(
          height: 200,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
          child: PieChart(PieChartData(
            sectionsSpace: 3,
            centerSpaceRadius: 50,
            sections: [
              if (fresh > 0) PieChartSectionData(value: fresh.toDouble(), color: AppTheme.secondary, title: 'Fresh', titleStyle: const TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w700)),
              if (soon > 0) PieChartSectionData(value: soon.toDouble(), color: AppTheme.accent, title: 'Soon', titleStyle: const TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w700)),
              if (expired > 0) PieChartSectionData(value: expired.toDouble(), color: AppTheme.warning, title: 'Exp', titleStyle: const TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w700)),
            ],
          )),
        ),
        const SizedBox(height: 24),
        const Text('Items by Category', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
        const SizedBox(height: 12),
        Container(
          height: 200,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
          child: BarChart(BarChartData(
            alignment: BarChartAlignment.spaceAround,
            maxY: (sortedCats.first.value + 1).toDouble(),
            barTouchData: BarTouchData(enabled: false),
            titlesData: FlTitlesData(
              leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 28, getTitlesWidget: (v, _) => Text(v.toInt().toString(), style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary)))),
              bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, _) {
                final idx = v.toInt();
                if (idx < 0 || idx >= sortedCats.length) return const SizedBox();
                return Text(sortedCats[idx].key.substring(0, 3), style: const TextStyle(fontSize: 9, color: AppTheme.textSecondary));
              })),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            gridData: FlGridData(show: true, drawVerticalLine: false),
            borderData: FlBorderData(show: false),
            barGroups: sortedCats.asMap().entries.map((e) => BarChartGroupData(
              x: e.key,
              barRods: [BarChartRodData(toY: e.value.value.toDouble(), color: AppTheme.chartColors[e.key % AppTheme.chartColors.length], width: 18, borderRadius: BorderRadius.circular(6))],
            )).toList(),
          )),
        ),
        const SizedBox(height: 24),
        const Text('Quick Tips', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
        const SizedBox(height: 12),
        _TipCard(Icons.shopping_cart_rounded, 'Refill Low Stock', 'You have $low items running low. Time to shop!', AppTheme.accent),
        _TipCard(Icons.eco_rounded, 'Use Expiring Items', '$soon items expire soon — check recipes to use them first.', AppTheme.secondary),
        _TipCard(Icons.recycling_rounded, 'Reduce Food Waste', 'Expired items: $expired. Plan meals around perishables.', AppTheme.warning),
        const SizedBox(height: 80),
      ]),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label, value;
  final Color color;
  const _StatCard(this.icon, this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: AppTheme.softShadow),
    child: Column(children: [
      Icon(icon, color: color, size: 22),
      const SizedBox(height: 4),
      Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: color)),
      Text(label, style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary), textAlign: TextAlign.center),
    ]),
  );
}

class _TipCard extends StatelessWidget {
  final IconData icon;
  final String title, body;
  final Color color;
  const _TipCard(this.icon, this.title, this.body, this.color);

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: AppTheme.softShadow, border: Border.all(color: color.withOpacity(0.2))),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
        width: 40, height: 40,
        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: color, size: 22),
      ),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: color)),
        const SizedBox(height: 3),
        Text(body, style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary, height: 1.4)),
      ])),
    ]),
  );
}

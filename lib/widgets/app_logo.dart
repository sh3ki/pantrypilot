import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool light;
  const AppLogo({super.key, this.size = 24, this.light = false});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: size * 1.6,
        height: size * 1.6,
        decoration: BoxDecoration(
          color: light ? Colors.white : AppTheme.surface,
          borderRadius: BorderRadius.circular(size * 0.35),
        ),
        padding: EdgeInsets.all(size * 0.22),
        child: Image.asset(
          'assets/images/pantrypilot logo.png',
          fit: BoxFit.contain,
        ),
      ),
      const SizedBox(width: 8),
      Text('PantryPilot', style: TextStyle(
        fontSize: size * 0.8,
        fontWeight: FontWeight.w800,
        color: light ? Colors.white : AppTheme.textPrimary,
      )),
    ]);
  }
}

class PantryItemTile extends StatelessWidget {
  final dynamic item;
  final VoidCallback? onTap;
  const PantryItemTile({super.key, required this.item, this.onTap});

  Color _statusColor() {
    final status = item.expiryStatus.toString();
    if (status.contains('expired')) return AppTheme.warning;
    if (status.contains('expiringSoon')) return AppTheme.accent;
    return AppTheme.secondary;
  }

  String _statusLabel() {
    final status = item.expiryStatus.toString();
    if (status.contains('expired')) return 'Expired';
    if (status.contains('expiringSoon')) return 'Soon';
    return 'Fresh';
  }

  @override
  Widget build(BuildContext context) {
    final color = _statusColor();
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: AppTheme.softShadow),
        child: Row(children: [
          Container(
            width: 50, height: 50,
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Center(child: Icon(item.icon, color: color, size: 24)),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(item.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: AppTheme.textPrimary)),
            Text('${item.quantity} ${item.unit}', style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary)),
          ])),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
              child: Text(_statusLabel(), style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: color)),
            ),
            const SizedBox(height: 4),
            Text('Exp: ${item.expiryDate}', style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
          ]),
        ]),
      ),
    );
  }
}

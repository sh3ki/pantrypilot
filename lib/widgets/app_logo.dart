import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool light;
  const AppLogo({super.key, this.size = 24, this.light = false});

  @override
  Widget build(BuildContext context) {
    final primary = light ? Colors.white : AppTheme.primary;
    final secondary = light ? const Color(0xFFFDE68A) : AppTheme.secondary;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Text('🥗', style: TextStyle(fontSize: size * 1.2)),
      const SizedBox(width: 6),
      RichText(text: TextSpan(children: [
        TextSpan(text: 'Pantry', style: TextStyle(fontSize: size, fontWeight: FontWeight.w800, color: primary)),
        TextSpan(text: 'Pilot', style: TextStyle(fontSize: size, fontWeight: FontWeight.w800, color: secondary)),
      ])),
    ]);
  }
}

class PantryItemTile extends StatelessWidget {
  final dynamic item;
  final VoidCallback? onTap;
  const PantryItemTile({super.key, required this.item, this.onTap});

  Color _statusColor() {
    final status = item.expiryStatus.toString();
    if (status.contains('expired')) return AppTheme.accent;
    if (status.contains('expiringSoon')) return AppTheme.secondary;
    return AppTheme.primary;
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
            child: Center(child: Text(item.emoji, style: const TextStyle(fontSize: 24))),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(item.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
            Text('${item.quantity} ${item.unit}', style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
          ])),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
              child: Text(_statusLabel(), style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: color)),
            ),
            const SizedBox(height: 4),
            Text('Exp: ${item.expiryDate}', style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
          ]),
        ]),
      ),
    );
  }
}

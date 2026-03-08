import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'main_navigation.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100));
    _fade = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeIn));
    _scale = Tween<double>(begin: 0.6, end: 1).animate(CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut));
    _ctrl.forward();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainNavigation()));
    });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.heroGradient),
        child: SafeArea(child: Center(child: FadeTransition(
          opacity: _fade,
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            ScaleTransition(scale: _scale, child: const Text('🥗', style: TextStyle(fontSize: 100))),
            const SizedBox(height: 20),
            RichText(text: const TextSpan(children: [
              TextSpan(text: 'Pantry', style: TextStyle(fontSize: 42, fontWeight: FontWeight.w800, color: Colors.white)),
              TextSpan(text: 'Pilot', style: TextStyle(fontSize: 42, fontWeight: FontWeight.w800, color: Color(0xFFFDE68A))),
            ])),
            const SizedBox(height: 8),
            const Text('Smart kitchen, less waste.', style: TextStyle(color: Colors.white70, fontSize: 16)),
            const SizedBox(height: 40),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              _Feature('🥦', 'Pantry'),
              const SizedBox(width: 28),
              _Feature('🛒', 'Shopping'),
              const SizedBox(width: 28),
              _Feature('👨‍🍳', 'Recipes'),
            ]),
          ]),
        ))),
      ),
    );
  }
}

class _Feature extends StatelessWidget {
  final String emoji, label;
  const _Feature(this.emoji, this.label);

  @override
  Widget build(BuildContext context) => Column(children: [
    Text(emoji, style: const TextStyle(fontSize: 26)),
    const SizedBox(height: 4),
    Text(label, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
  ]);
}

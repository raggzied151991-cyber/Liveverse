import 'dart:math' as math;
import 'package:flutter/material.dart';

const _gold = Color(0xFFFFD477);
const _ink = Color(0xFF151A2D);

Color supportColor(int level) {
  if (level < 10) return const Color(0xFF43D7D0);
  if (level < 20) return const Color(0xFF51C978);
  if (level < 30) return const Color(0xFF477FE8);
  if (level < 40) return const Color(0xFFE45B55);
  if (level < 50) return const Color(0xFFFFB52E);
  if (level < 60) return const Color(0xFFB46BE8);
  if (level < 70) return const Color(0xFF37CFA7);
  if (level < 80) return const Color(0xFF36B9E8);
  if (level < 90) return const Color(0xFFE477C8);
  return const Color(0xFFFFD05B);
}

class AnimatedSupportBadge extends StatefulWidget {
  final int level;
  const AnimatedSupportBadge({super.key, required this.level});

  @override
  State<AnimatedSupportBadge> createState() => _AnimatedSupportBadgeState();
}

class _AnimatedSupportBadgeState extends State<AnimatedSupportBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final level = widget.level.clamp(1, 100);
    final color = supportColor(level);
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final pulse = .94 + .06 * math.sin(_controller.value * math.pi * 2);
        return Transform.scale(
          scale: pulse,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [color.withValues(alpha: .95), color.withValues(alpha: .55)]),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: _gold, width: 1.2),
              boxShadow: [BoxShadow(color: color.withValues(alpha: .38), blurRadius: 9, spreadRadius: 1)],
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.pets, size: 15, color: Colors.white.withValues(alpha: .98)),
              const SizedBox(width: 4),
              Text('SUPPORT $level', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: .3)),
            ]),
          ),
        );
      },
    );
  }
}

class AnimatedVipBadge extends StatefulWidget {
  final int level;
  const AnimatedVipBadge({super.key, required this.level});

  @override
  State<AnimatedVipBadge> createState() => _AnimatedVipBadgeState();
}

class _AnimatedVipBadgeState extends State<AnimatedVipBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final level = widget.level.clamp(1, 10);
    final colors = [
      const Color(0xFF8EAA9B), const Color(0xFF6E9DBA),
      const Color(0xFFC59A61), const Color(0xFFB76B55),
      const Color(0xFF8B9AA8), const Color(0xFF9A78BD),
      const Color(0xFF5C9FC0), const Color(0xFF4C9C83),
      const Color(0xFFC58B54), const Color(0xFFE6B94E),
    ];
    final color = colors[level - 1];
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [color, _ink]),
          borderRadius: BorderRadius.circular(9),
          border: Border.all(color: _gold, width: 1.1),
          boxShadow: [BoxShadow(color: color.withValues(alpha: .4), blurRadius: 7)],
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Transform.rotate(angle: math.sin(_controller.value * math.pi * 2) * .08,
            child: const Icon(Icons.workspace_premium, size: 16, color: _gold)),
          const SizedBox(width: 4),
          Text('VIP $level', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w900)),
          const SizedBox(width: 3),
          const Icon(Icons.auto_awesome, size: 11, color: _gold),
        ]),
      ),
    );
  }
}

class AnimatedNamePlate extends StatefulWidget {
  final String title;
  final IconData icon;
  final Color color;
  const AnimatedNamePlate({super.key, required this.title, required this.icon, this.color = const Color(0xFFB78335)});

  @override
  State<AnimatedNamePlate> createState() => _AnimatedNamePlateState();
}

class _AnimatedNamePlateState extends State<AnimatedNamePlate>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this, duration: const Duration(milliseconds: 3000),
  )..repeat();

  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _controller,
    builder: (context, child) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(-1.5 + 3 * _controller.value, 0),
          end: Alignment(1.5 + 3 * _controller.value, 0),
          colors: [widget.color.withValues(alpha: .72), const Color(0xFF30233D), widget.color.withValues(alpha: .72)],
        ),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _gold.withValues(alpha: .9)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(widget.icon, color: _gold, size: 14),
        const SizedBox(width: 5),
        Text(widget.title, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
      ]),
    ),
  );
}

class BadgeShowcase extends StatelessWidget {
  const BadgeShowcase({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: _ink,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: const Color(0xFF9B7A43).withValues(alpha: .55)),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('LIVEVERSE ELITE ACCESSORIES', style: TextStyle(color: _gold, fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: .5)),
      const SizedBox(height: 6),
      const Text('Animated badges, frames and name plates', style: TextStyle(color: Colors.white70, fontSize: 11)),
      const SizedBox(height: 16),
      const Wrap(spacing: 8, runSpacing: 9, children: [
        AnimatedVipBadge(level: 1), AnimatedVipBadge(level: 5), AnimatedVipBadge(level: 10),
      ]),
      const SizedBox(height: 13),
      const Wrap(spacing: 8, runSpacing: 9, children: [
        AnimatedSupportBadge(level: 1), AnimatedSupportBadge(level: 30), AnimatedSupportBadge(level: 70), AnimatedSupportBadge(level: 100),
      ]),
      const SizedBox(height: 13),
      const Wrap(spacing: 8, runSpacing: 9, children: [
        AnimatedNamePlate(title: 'LIVE LEGEND', icon: Icons.workspace_premium, color: Color(0xFFB78335)),
        AnimatedNamePlate(title: 'TOP CREATOR', icon: Icons.star, color: Color(0xFF397C9B)),
        AnimatedNamePlate(title: 'COMMUNITY HERO', icon: Icons.favorite, color: Color(0xFF8D4C78)),
      ]),
      const SizedBox(height: 12),
      const Text('Preview only • levels and rewards are demo data', style: TextStyle(color: Colors.white54, fontSize: 10)),
    ]),
  );
}

import 'dart:math';
import 'package:flutter/material.dart';

class PremiumBackground extends StatefulWidget {
  final Widget child;
  const PremiumBackground({super.key, required this.child});

  @override
  State<PremiumBackground> createState() => _PremiumBackgroundState();
}

class _PremiumBackgroundState extends State<PremiumBackground> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  // Shapes configuration
  List<OrbConfig> get _orbs {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (isDark) {
      return [
        OrbConfig(color: const Color(0xFF1E1E2C), radius: 150, align: const Alignment(-0.9, -0.9)), // Dark Surface
        OrbConfig(color: const Color(0xFF2C2C3E), radius: 180, align: const Alignment(1.1, -0.6)), // Slightly lighter
        OrbConfig(color: const Color(0xFF121212), radius: 180, align: const Alignment(-0.8, 0.4)),  // Black
        OrbConfig(color: const Color(0xFF222233), radius: 160, align: const Alignment(1.0, 1.0)),   
      ];
    }
    return [
      OrbConfig(color: const Color(0xFFFDFDFD), radius: 150, align: const Alignment(-0.9, -0.9)), // Almost pure white
      OrbConfig(color: const Color(0xFFF8F8F8), radius: 180, align: const Alignment(1.1, -0.6)), 
      OrbConfig(color: const Color(0xFFF5F5F5), radius: 180, align: const Alignment(-0.8, 0.4)),  // Neutral Gray
      OrbConfig(color: const Color(0xFFFAFAFA), radius: 160, align: const Alignment(1.0, 1.0)),   
    ];
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        // Base Background
        Container(color: isDark ? const Color(0xFF121212) : Colors.white),

        // Moving Orbs
        ..._orbs.asMap().entries.map((entry) {
          final index = entry.key;
          final orb = entry.value;
          
          // Create staggered movement
          final offsetAnimation = Tween<Offset>(
            begin: Offset.zero,
            end: Offset(
              (index % 2 == 0 ? 0.05 : -0.05), 
              (index % 2 == 0 ? 0.05 : -0.05)
            ),
          ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine));

          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Align(
                alignment: Alignment(
                  orb.align.x + offsetAnimation.value.dx,
                  orb.align.y + offsetAnimation.value.dy,
                ),
                child: Container(
                  width: orb.radius * 2,
                  height: orb.radius * 2,
                    decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: orb.color.withValues(alpha: 0.2), // Very subtle opacity
                    boxShadow: [
                      BoxShadow(
                        color: orb.color,
                        blurRadius: 60, // Softer blur
                        spreadRadius: 20,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }),

        // Overlay with slight transparency to blend it further if needed
        Container(color: (isDark ? Colors.black : Colors.white).withValues(alpha: 0.05)),

        // Content
        widget.child,
      ],
    );
  }
}

class OrbConfig {
  final Color color;
  final double radius;
  final Alignment align;

  OrbConfig({required this.color, required this.radius, required this.align});
}

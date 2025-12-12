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
  // Shapes configuration
  final List<OrbConfig> _orbs = [
    OrbConfig(color: const Color(0xFFF3F4F6), radius: 150, align: const Alignment(-0.8, -0.8)), 
    OrbConfig(color: const Color(0xFFF9FAFB), radius: 200, align: const Alignment(0.8, -0.4)),  
    OrbConfig(color: const Color(0xFFE5E7EB), radius: 180, align: const Alignment(-0.5, 0.5)),  
    OrbConfig(color: const Color(0xFFF3F4F6), radius: 160, align: const Alignment(0.9, 0.9)),   
  ];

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
    return Stack(
      children: [
        // Base White Background
        Container(color: Colors.white),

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
                    color: orb.color.withValues(alpha: 0.8), // increased opacity for definition
                    boxShadow: [
                      BoxShadow(
                        color: orb.color,
                        blurRadius: 40, // Reduced from 100 for more definition
                        spreadRadius: 20, // Reduced from 50
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }),

        // Overlay with slight white transparency to blend it further if needed
        Container(color: Colors.white.withValues(alpha: 0.3)),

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

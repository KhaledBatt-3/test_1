import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class ProgressRing extends StatefulWidget {
  const ProgressRing({super.key});

  @override
  State<ProgressRing> createState() => _ProgressRingState();
}

class _ProgressRingState extends State<ProgressRing> with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(); // Rotate indefinitely

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true); // Pulse in and out
  }

  @override
  void dispose() {
    _controller.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 140,
      height: 140,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Inner "Mind Energy" Blob with Pulse
          ScaleTransition(
            scale: Tween<double>(begin: 0.85, end: 1.15).animate(
              CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
            ),
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.8),
                    AppColors.primaryVariant.withOpacity(0.4),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),

          // Outer Ring Background (Track)
          SizedBox(
            width: 120,
            height: 120,
            child: CircularProgressIndicator(
              value: 1.0, 
              strokeWidth: 12,
              color: Colors.white.withOpacity(0.3),
              strokeCap: StrokeCap.round,
            ),
          ),

          // Rotating Colored Ring
          RotationTransition(
            turns: _controller,
            child: SizedBox(
              width: 120,
              height: 120,
              child: CircularProgressIndicator(
                value: 0.25, // Quarter circle that moves
                strokeWidth: 12,
                color: AppColors.primaryVariant,
                strokeCap: StrokeCap.round,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

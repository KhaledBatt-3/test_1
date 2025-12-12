import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/session_provider.dart';

class BrainWaveVisualizer extends StatefulWidget {
  const BrainWaveVisualizer({super.key});

  @override
  State<BrainWaveVisualizer> createState() => _BrainWaveVisualizerState();
}

class _BrainWaveVisualizerState extends State<BrainWaveVisualizer> with TickerProviderStateMixin {
  late AnimationController _brainController;
  late AnimationController _ringController;

  @override
  void initState() {
    super.initState();
    _brainController = AnimationController(vsync: this, duration: const Duration(seconds: 15))..repeat();
    _ringController = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
  }

  @override
  void dispose() {
    _brainController.dispose();
    _ringController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Use Consumer to safely access Riverpod providers within a standard StatefulWidget
    return Consumer(
      builder: (context, ref, child) {
        final points = ref.watch(mindPointsProvider);

        return SizedBox(
          width: 220, // ample space for glow
          height: 220,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // 1. The 3D Brain Visualizer (Inner)
              AnimatedBuilder(
                animation: _brainController,
                builder: (context, child) {
                  return CustomPaint(
                    size: const Size(180, 180), // Matched to ring size
                    painter: _BrainPainter(_brainController.value, points),
                  );
                },
              ),
              
              // 2. Outer Ring Background (Track)
              SizedBox(
                width: 180,
                height: 180,
                child: CircularProgressIndicator(
                  value: 1.0, 
                  strokeWidth: 2, // Thinner track
                  color: AppColors.primary.withOpacity(0.1),
                  strokeCap: StrokeCap.round,
                ),
              ),

              // 3. Rotating Colored Ring Segments
              RotationTransition(
                turns: _ringController,
                child: SizedBox(
                  width: 180,
                  height: 180,
                  child: CircularProgressIndicator(
                    value: 0.35, // 35% filled
                    strokeWidth: 3, // Thin sleek line
                    color: _getLevelColor(points).withOpacity(0.5),
                    strokeCap: StrokeCap.round,
                  ),
                ),
              ),
              
              // 4. Counter-Rotating Inner Ring (Subtle detail)
              RotationTransition(
                turns: ReverseAnimation(_ringController),
                child: SizedBox(
                  width: 160,
                  height: 160,
                  child: CircularProgressIndicator(
                    value: 0.15, 
                    strokeWidth: 1, 
                    color: AppColors.secondary.withOpacity(0.4),
                    strokeCap: StrokeCap.round,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Color _getLevelColor(int points) {
    if (points >= 500) return Colors.amber; // Level 3: Gold
    if (points >= 200) return Colors.purpleAccent; // Level 2: Purple
    return AppColors.primary; // Level 1: Blue
  }
}

class _BrainPainter extends CustomPainter {
  final double rotation;
  final int points;

  _BrainPainter(this.rotation, this.points);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8 // Thinner lines
      ..strokeCap = StrokeCap.round;

    // Brain dimensions - confined to fit inside 180px ring
    const int numSlices = 14; 
    const double radius = 38.0; // Reduced radius to fit comfortably
    
    // Rotation
    double angleY = rotation * 2 * pi;
    double cosY = cos(angleY);
    double sinY = sin(angleY);
    
    // Tilt X slightly
    double tilt = 0.2;
    double cosX = cos(tilt);
    double sinX = sin(tilt);

    // Determine Level Characteristics
    Color baseColor;
    double complexity = 1.0;

    if (points >= 500) {
      baseColor = Colors.amber;
      complexity = 2.0; // More noise
    } else if (points >= 200) {
      baseColor = Colors.purpleAccent;
      complexity = 1.5;
    } else {
      baseColor = AppColors.primary;
      complexity = 1.0;
    }

    // Draw slices
    for (int i = 0; i < numSlices; i++) {
        // Vertical position of the slice (y-axis)
        double yNorm = (i / (numSlices - 1)) * 2 - 1; // -1 to 1
        double yPos = yNorm * radius * 0.9;
        
        // Radius of the brain slice at this height (ellipsoid approx)
        double sliceRadius = sqrt(1.0 - (yNorm * yNorm).clamp(0.0, 1.0)) * radius;

        // Color gradient based on height
        paint.color = baseColor.withOpacity(0.4 + (0.4 * cos(yNorm * pi)));

        // Draw the WAVE path for this slice
        Path path = Path();
        bool started = false;
        
        // Steps around the circle
        const int steps = 60;
        for (int j = 0; j <= steps; j++) {
            double theta = (j / steps) * 2 * pi;
            
            // Basic Circle shape
            double xBase = sliceRadius * cos(theta);
            double zBase = sliceRadius * sin(theta) * 1.2;
            
            // Add Structure (Lobes)
            double indent = (1.0 - 0.2 * pow(cos(theta * 2), 2));
            xBase *= indent * 1.0; 
            zBase *= indent * 0.85; 
            
            // Add Wave Motion
            // Complexity multiplier affects frequency
            double noise = sin((theta * (6 + complexity)) + (rotation * 10 * pi));
            double waveAmp = 1.2 * complexity; // More points = bigger/faster waves
            
            double xFinal = xBase + (noise * waveAmp * 0.2); 
            double yFinal = yPos + (noise * waveAmp);
            
            // 3D Rotation
            // Rotate Y
            double rx = xFinal * cosY - zBase * sinY;
            double rz = xFinal * sinY + zBase * cosY;
            
            // Rotate Tilt X
            double pry = yFinal * cosX - rz * sinX;
            double prz = yFinal * sinX + rz * cosX;
            
            // Project
            double scale = 180 / (500 + prz);
            double px = center.dx + (rx * scale * 3.0); 
            double py = center.dy + (pry * scale * 3.0);

            if (!started) {
                path.moveTo(px, py);
                started = true;
            } else {
                path.lineTo(px, py);
            }
        }
        path.close();
        canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BrainPainter oldDelegate) => 
      rotation != oldDelegate.rotation || points != oldDelegate.points;
}

import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'dart:math';

class ConfettiHelper {
  static ConfettiController? _controller;
  static OverlayEntry? _overlayEntry;

  static void celebrate(BuildContext context) {
    if (_controller != null && _controller!.state == ConfettiControllerState.playing) {
      return; // Already playing
    }

    _controller = ConfettiController(duration: const Duration(seconds: 2));
    
    _overlayEntry = OverlayEntry(
      builder: (context) => Align(
        alignment: Alignment.topCenter,
        child: ConfettiWidget(
          confettiController: _controller!,
          blastDirectionality: BlastDirectionality.explosive,
          particleDrag: 0.05,
          emissionFrequency: 0.05,
          numberOfParticles: 30,
          gravity: 0.3,
          shouldLoop: false,
          colors: const [
            Color(0xFF9553FF), // primary
            Color(0xFFB18CFF), // primaryVariant
            Color(0xFFFF9F7B), // secondary
            Color(0xFF10B981), // success
          ],
          createParticlePath: (size) {
            final path = Path();
            path.addOval(Rect.fromCircle(center: Offset.zero, radius: size.width / 2));
            return path;
          },
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
    _controller!.play();

    Future.delayed(const Duration(seconds: 3), () {
      _overlayEntry?.remove();
      _overlayEntry = null;
      _controller?.dispose();
      _controller = null;
    });
  }
}

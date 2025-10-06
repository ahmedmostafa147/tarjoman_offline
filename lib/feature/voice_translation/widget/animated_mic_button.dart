// lib/feature/voice_translation/widgets/animated_mic_button.dart
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AnimatedMicButton extends StatefulWidget {
  final bool isListening;
  final VoidCallback onTap;

  const AnimatedMicButton({
    super.key,
    required this.isListening,
    required this.onTap,
  });

  @override
  State<AnimatedMicButton> createState() => _AnimatedMicButtonState();
}

class _AnimatedMicButtonState extends State<AnimatedMicButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: widget.isListening
          ? WaveformPainter(
              animation: _controller,
              color: Theme.of(context).colorScheme.primary,
            )
          : null,
      child: GestureDetector(
        onTap: widget.onTap,
        child: CircleAvatar(
          radius: 45.r,
          backgroundColor: widget.isListening
              ? Colors.red.shade700
              : Theme.of(context).colorScheme.primary,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) => ScaleTransition(
              scale: animation,
              child: child,
            ),
            child: Icon(
              widget.isListening ? Icons.stop_rounded : Icons.mic_none_rounded,
              key: ValueKey(widget.isListening),
              size: 45.sp,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

class WaveformPainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;

  WaveformPainter({required this.animation, required this.color})
      : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 + 15.w;

    final path = Path();

    for (double angle = 0; angle < 2 * pi; angle += 0.04) {
      final animationValue = animation.value;
      
      // Combine multiple sine waves for a more organic look
      final wave1 = sin(angle * 15 + animationValue * 2 * pi) * 2.5;
      final wave2 = sin(angle * 25 + animationValue * 2 * pi * 0.5) * 2.0;
      final wave3 = cos(angle * 10 - animationValue * 2 * pi) * 3.0;
      
      final amplitude = 8.w + wave1 + wave2 + wave3;
      
      final r = radius + amplitude;
      final x = center.dx + r * cos(angle);
      final y = center.dy + r * sin(angle);

      if (angle == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
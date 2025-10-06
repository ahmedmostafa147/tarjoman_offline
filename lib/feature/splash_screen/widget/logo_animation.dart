import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LogoAnimation extends StatelessWidget {
  final bool isDark;
  const LogoAnimation({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 800),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Container(
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: isDark
                    ? [const Color(0xFF00D4FF), const Color(0xFF0099CC)]
                    : [const Color(0xFF1E88E5), const Color(0xFF1565C0)],
              ),
              boxShadow: [
                BoxShadow(
                  color:
                      (isDark
                              ? const Color(0xFF00D4FF)
                              : const Color(0xFF1E88E5))
                          .withOpacity(0.3),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Icon(
              Icons.translate_rounded,
              size: 64.sp,
              color: Colors.white,
            ),
          ),
        );
      },
    );
  }
}

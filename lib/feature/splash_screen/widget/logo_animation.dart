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
                    : [const Color.fromARGB(255, 25, 79, 126), const Color(0xFF1565C0)],
              ),
              boxShadow: [
                BoxShadow(
                  color:
                      (isDark
                              ? const Color.fromARGB(255, 17, 47, 53)
                              : const Color.fromARGB(255, 47, 94, 136))
                          .withOpacity(0.3),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Image.asset(
              isDark
                  ? 'assets/images/logo.png'
                  : 'assets/images/logo.png',
              width: 100.w,
              height: 100.w,
            ),
          ),
        );
      },
    );
  }
}

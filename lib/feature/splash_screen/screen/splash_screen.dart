// lib/feature/splash/screen/splash_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_offline_ml/feature/splash_screen/cubit/splash_cubit.dart';
import 'package:test_offline_ml/feature/splash_screen/widget/check_list.dart';
import 'package:test_offline_ml/feature/splash_screen/widget/logo_animation.dart';
import 'package:test_offline_ml/feature/splash_screen/widget/setup_setting.dart';
import 'package:test_offline_ml/feature/splash_screen/widget/subtitle.dart';
import 'package:test_offline_ml/feature/splash_screen/widget/title_animation.dart';
import 'package:test_offline_ml/shared/widgets/main_navigation.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.read<SplashCubit>(),
      child: BlocListener<SplashCubit, SplashState>(
        listener: (context, state) {
          if (state.canNavigate) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const MainNavigation()),
            );
          }
        },
        child: const _SplashView(),
      ),
    );
  }
}

class _SplashView extends StatelessWidget {
  const _SplashView();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
                    const Color(0xFF1A1A2E),
                    const Color(0xFF16213E),
                    const Color(0xFF0F3460),
                  ]
                : [
                    const Color(0xFFF8F9FA),
                    const Color(0xFFE3F2FD),
                    const Color(0xFFBBDEFB),
                  ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 40.h),
            child: Column(
              children: [
                const Spacer(flex: 2),
                LogoAnimation(isDark: isDark),
                SizedBox(height: 24.h),
                const TitleAnimation(),
                SizedBox(height: 8.h),
                Subtitle(),
                const Spacer(flex: 3),
                CheckList(),
                const Spacer(flex: 2),
                ActionSection(),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// lib/feature/splash/screen/splash_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_offline_ml/feature/splash/cubit/splash_cubit.dart';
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
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Icon(Icons.translate_rounded, size: 80.sp, color: Theme.of(context).colorScheme.primary),
              SizedBox(height: 16.h),
              Text(
                'المترجم الفوري',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                'يعمل بدون إنترنت',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey),
              ),
              const Spacer(),
              BlocBuilder<SplashCubit, SplashState>(
                builder: (context, state) {
                  return Column(
                    children: List.generate(state.checkResults.length, (index) {
                      final check = state.checkResults[index];
                      return AnimatedSize(
                        duration: const Duration(milliseconds: 300),
                        child: _CheckListItem(
                          text: check.name,
                          status: check.status,
                        ),
                      );
                    }),
                  );
                },
              ),
              SizedBox(height: 30.h),
              _buildStatusFooter(),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildStatusFooter() {
    return BlocBuilder<SplashCubit, SplashState>(
      builder: (context, state) {
        if (state.status == SplashStatus.needsSetup) {
          return Column(
            children: [
              Text(
                'بعض الإعدادات مطلوبة!',
                style: TextStyle(fontSize: 16.sp, color: Colors.amber.shade800, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8.h),
              Text(
                'يرجى التأكد من الصلاحيات وتنزيل حزم اللغات من الإعدادات.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade600),
              ),
              SizedBox(height: 16.h),
              ElevatedButton(
                onPressed: () {
                  // Navigate to the main app anyway, user can fix it from settings
                   Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const MainNavigation()),
                  );
                },
                child: const Text('المتابعة إلى التطبيق'),
              ),
            ],
          );
        }
        return const SizedBox(height: 80); // Placeholder for alignment
      },
    );
  }
}

class _CheckListItem extends StatelessWidget {
  final String text;
  final CheckStatus status;

  const _CheckListItem({required this.text, required this.status});

  @override
  Widget build(BuildContext context) {
    Widget icon;
    switch (status) {
      case CheckStatus.checking:
        icon = SizedBox(width: 16.w, height: 16.w, child: const CircularProgressIndicator(strokeWidth: 2));
        break;
      case CheckStatus.success:
        icon = Icon(Icons.check_circle_rounded, color: Colors.green, size: 20.sp);
        break;
      case CheckStatus.failure:
        icon = Icon(Icons.cancel_rounded, color: Colors.red, size: 20.sp);
        break;
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) => FadeTransition(opacity: animation, child: child),
            child: icon,
          ),
          SizedBox(width: 12.w),
          Text(text, style: TextStyle(fontSize: 15.sp)),
        ],
      ),
    );
  }
}
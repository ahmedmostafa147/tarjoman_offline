import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_offline_ml/feature/splash_screen/cubit/splash_cubit.dart';
import 'package:test_offline_ml/shared/widgets/main_navigation.dart';

class ActionSection extends StatelessWidget {
  const ActionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SplashCubit, SplashState>(
      builder: (context, state) {
        if (state.status == SplashStatus.needsSetup) {
          return SetupNeed();
        }
        return const SizedBox(height: 60);
      },
    );
  }
}

class SetupNeed extends StatelessWidget {
  const SetupNeed({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.read<SplashCubit>().state;

    String problemTitle = 'يلزم إعداد إضافي';
    String problemDescription = '';
    IconData problemIcon = Icons.warning_rounded;
    VoidCallback? actionCallback;

    final hasPermissionIssue =
        state.checkResults.isNotEmpty &&
        (state.checkResults[0].status == CheckStatus.failure ||
            state.checkResults[1].status == CheckStatus.failure);

    final hasModelIssue =
        state.checkResults.length > 2 &&
        state.checkResults[2].status == CheckStatus.failure;

    if (hasPermissionIssue) {
      problemTitle = 'صلاحية الميكروفون مطلوبة';
      problemDescription =
          'التطبيق يحتاج صلاحية الميكروفون للترجمة الصوتية. يرجى السماح بالوصول من إعدادات الجهاز.';
      problemIcon = Icons.mic_off_rounded;
    } else if (hasModelIssue) {
      problemTitle = 'حزم اللغات غير محملة';
      problemDescription =
          'يجب تحميل حزم اللغات الأساسية (العربية والإنجليزية) للبدء.';
      problemIcon = Icons.download_rounded;
      actionCallback = () {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const MainNavigation()),
        );
      };
    }

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.scale(
            scale: 0.9 + (0.1 * value),
            child: Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: Colors.amber.shade200, width: 2),
              ),
              child: Column(
                children: [
                  Icon(problemIcon, size: 48.sp, color: Colors.amber.shade800),
                  SizedBox(height: 12.h),
                  Text(
                    problemTitle,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber.shade900,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    problemDescription,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.amber.shade800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16.h),
                  if (actionCallback != null)
                    ElevatedButton.icon(
                      onPressed: actionCallback,
                      icon: const Icon(Icons.settings),
                      label: const Text('افتح الإعدادات'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber.shade700,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                          vertical: 14.h,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                    )
                  else
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (_) => const MainNavigation(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber.shade700,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                          vertical: 14.h,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: const Text('المتابعة إلى التطبيق'),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

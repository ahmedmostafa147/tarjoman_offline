import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:test_offline_ml/feature/check_system/cubit/check_system_cubit.dart';
import 'package:test_offline_ml/shared/widgets/main_navigation.dart';

class LanguageSetupScreen extends StatelessWidget {
  const LanguageSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إعداد حزم اللغات')),
      body: Center(
        child: Text(
          'هنا يمكن للمستخدم تحميل أو إعداد حزم الترجمة.',
          style: TextStyle(fontSize: 18.sp),
        ),
      ),
    );
  }
}

class ActionSection extends StatelessWidget {
  const ActionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckSystemCubit, CheckSystemState>(
      builder: (context, state) {
        if (state.status == CheckSystemStatus.needsSetup &&
            state.failedChecks.isNotEmpty) {
          final failed = state.failedChecks.first;

          // تحديد الإجراء المناسب حسب نوع الفشل
          VoidCallback? action;
          if (failed.name.contains('الميكروفون')) {
            action = () async {
              final status = await Permission.microphone.status;
              if (status.isDenied) {
                await openAppSettings();
              } else {
                // أعد المحاولة بعد السماح
                context.read<CheckSystemCubit>().runSystemChecks();
              }
            };
          } else if (failed.name.contains('اللغات')) {
            action = () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const LanguageSetupScreen()),
              );
            };
          }

          return SetupNeed(check: failed, actionCallback: action);
        }

        return const SizedBox(height: 60);
      },
    );
  }
}

class SetupNeed extends StatelessWidget {
  final SystemCheckResult check;
  final VoidCallback? actionCallback;

  const SetupNeed({super.key, required this.check, this.actionCallback});

  @override
  Widget build(BuildContext context) {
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
                  Icon(
                    Icons.warning_amber_rounded,
                    size: 48.sp,
                    color: Colors.amber.shade800,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    check.failureDescription ?? 'حدث خطأ غير معروف',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber.shade900,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    check.solution ?? 'يرجى مراجعة الإعدادات.',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.amber.shade800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16.h),
                  ElevatedButton.icon(
                    onPressed:
                        actionCallback ??
                        () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (_) => const MainNavigation(),
                            ),
                          );
                        },
                    icon: Icon(
                      actionCallback != null
                          ? Icons.settings
                          : Icons.arrow_forward,
                    ),
                    label: Text(
                      actionCallback != null
                          ? 'افتح الإعدادات'
                          : 'المتابعة إلى التطبيق',
                    ),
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

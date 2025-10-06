import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_offline_ml/feature/check_system/cubit/check_system_cubit.dart';

class CheckList extends StatelessWidget {
  const CheckList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckSystemCubit, CheckSystemState>(
      builder: (context, state) {
        if (state.checkResults.isEmpty) {
          return const SizedBox.shrink();
        }

        return Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor.withOpacity(0.5),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: Theme.of(context).dividerColor.withOpacity(0.1),
            ),
          ),
          child: Column(
            children: state.checkResults.asMap().entries.map((entry) {
              final index = entry.key;
              final check = entry.value;
              return TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: Duration(milliseconds: 400 + (index * 200)),
                curve: Curves.easeOut,
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 20 * (1 - value)),
                      child: _CheckListItem(
                        text: check.name,
                        status: check.status,
                      ),
                    ),
                  );
                },
              );
            }).toList(),
          ),
        );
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
    Color iconColor;

    switch (status) {
      case CheckStatus.checking:
        icon = SizedBox(
          width: 20.w,
          height: 20.w,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            valueColor: AlwaysStoppedAnimation(
              Theme.of(context).colorScheme.primary,
            ),
          ),
        );
        iconColor = Theme.of(context).colorScheme.primary;
        break;
      case CheckStatus.success:
        icon = Icon(
          Icons.check_circle_rounded,
          size: 24.sp,
          color: Colors.green.shade600,
        );
        iconColor = Colors.green.shade600;
        break;
      case CheckStatus.failure:
        icon = Icon(
          Icons.error_rounded,
          size: 24.sp,
          color: Colors.red.shade600,
        );
        iconColor = Colors.red.shade600;
        break;
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Row(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) => ScaleTransition(
              scale: animation,
              child: FadeTransition(opacity: animation, child: child),
            ),
            child: Container(key: ValueKey(status), child: icon),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15.sp,
                color: status == CheckStatus.failure
                    ? Colors.red.shade700
                    : Theme.of(context).textTheme.bodyLarge?.color,
                fontWeight: status == CheckStatus.failure
                    ? FontWeight.w600
                    : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

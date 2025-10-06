// lib/feature/setting/screen/setting_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_offline_ml/core/constants/supported_languages.dart';
import 'package:test_offline_ml/feature/text_translation/cubit/translation_cubit.dart';

import '../../../../core/theme/cubit/theme_cubit.dart';
import '../cubit/settings_cubit.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: const Text('الإعدادات'),
            floating: true,
            pinned: true,
          ),
          SliverToBoxAdapter(
            child: BlocListener<SettingsCubit, SettingsState>(
              listener: (context, state) {
                if (state is SettingsError) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.redAccent,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                    );
                }
              },
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  children: [
                    const _GeneralSettingsSection(),
                    SizedBox(height: 16.h),
                    const _LanguageManagementSection(),
                    SizedBox(height: 16.h),
                    const _DataManagementSection(),
                    SizedBox(height: 16.h),
                    const _AboutSection(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- Sections ---

class _GeneralSettingsSection extends StatelessWidget {
  const _GeneralSettingsSection();

  @override
  Widget build(BuildContext context) {
    return _ModernSettingsCard(
      title: 'الإعدادات العامة',
      icon: Icons.tune_rounded,
      children: const [_ThemeSelectionTile()],
    );
  }
}

class _LanguageManagementSection extends StatelessWidget {
  const _LanguageManagementSection();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        if (state is SettingsLoading) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(40.h),
              child: const CircularProgressIndicator(),
            ),
          );
        }

        if (state is SettingsLoaded) {
          final downloadedCount = state.downloadedModels.length;
          final totalCount = state.allAvailableModels.length;

          return _ModernSettingsCard(
            title: 'حزم اللغات',
            icon: Icons.language_rounded,
            subtitle: '$downloadedCount من $totalCount محملة',
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: _buildStorageInfo(context, state),
              ),
              const Divider(height: 1),
              ...state.allAvailableModels.keys.map((code) {
                final name = state.allAvailableModels[code]!;
                final isDownloaded = state.downloadedModels.contains(code);
                final isInProgress = state.modelsInProgress.contains(code);
                final language = SupportedLanguages.getLanguageByCode(code);

                return _ModernLanguageTile(
                  flag: language.flag,
                  name: name,
                  englishName: language.englishName,
                  isDownloaded: isDownloaded,
                  isInProgress: isInProgress,
                  onDownload: () =>
                      context.read<SettingsCubit>().downloadModel(code),
                  onDelete: () =>
                      context.read<SettingsCubit>().deleteModel(code),
                );
              }).toList(),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildStorageInfo(BuildContext context, SettingsLoaded state) {
    final downloadedCount = state.downloadedModels.length;
    final totalCount = state.allAvailableModels.length;
    final progress = downloadedCount / totalCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.storage_rounded,
              size: 20.sp,
              color: Theme.of(context).colorScheme.primary,
            ),
            SizedBox(width: 8.w),
            Text(
              'المساحة المستخدمة',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
            const Spacer(),
            Text(
              '~${(downloadedCount * 45).toStringAsFixed(0)} MB',
              style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade600),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8.h,
            backgroundColor: Theme.of(
              context,
            ).colorScheme.primary.withOpacity(0.1),
            valueColor: AlwaysStoppedAnimation(
              Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
      ],
    );
  }
}

class _DataManagementSection extends StatelessWidget {
  const _DataManagementSection();

  @override
  Widget build(BuildContext context) {
    return _ModernSettingsCard(
      title: 'البيانات والخصوصية',
      icon: Icons.shield_rounded,
      children: [
        _ModernListTile(
          leading: Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.delete_sweep_rounded,
              color: Colors.red.shade600,
              size: 24.sp,
            ),
          ),
          title: 'مسح سجل الترجمة',
          subtitle: 'حذف جميع الترجمات المحفوظة',
          onTap: () => _showClearHistoryConfirmation(context),
        ),
      ],
    );
  }

  void _showClearHistoryConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        title: Row(
          children: [
            Icon(
              Icons.warning_rounded,
              color: Colors.orange.shade700,
              size: 28.sp,
            ),
            SizedBox(width: 12.w),
            const Text('تأكيد الحذف'),
          ],
        ),
        content: const Text(
          'هل أنت متأكد من رغبتك في مسح سجل الترجمة بالكامل؟ لا يمكن التراجع عن هذا الإجراء.',
        ),
        actions: [
          TextButton(
            child: const Text('إلغاء'),
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red.shade600),
            child: const Text('مسح'),
            onPressed: () {
              context.read<TranslationCubit>().clearHistory();
              Navigator.of(dialogContext).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('تم مسح السجل بنجاح'),
                  backgroundColor: Colors.green.shade600,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _AboutSection extends StatelessWidget {
  const _AboutSection();

  @override
  Widget build(BuildContext context) {
    return _ModernSettingsCard(
      title: 'حول التطبيق',
      icon: Icons.info_rounded,
      children: [
        _ModernListTile(
          leading: Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.info_outline_rounded,
              color: Theme.of(context).colorScheme.primary,
              size: 24.sp,
            ),
          ),
          title: 'الإصدار',
          subtitle: '1.0.0',
        ),
        _ModernListTile(
          leading: Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: Colors.purple.shade50,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.code_rounded,
              color: Colors.purple.shade600,
              size: 24.sp,
            ),
          ),
          title: 'مفتوح المصدر',
          subtitle: 'مبني باستخدام Flutter و ML Kit',
        ),
      ],
    );
  }
}

// --- Reusable Widgets ---

class _ModernSettingsCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String? subtitle;
  final List<Widget> children;

  const _ModernSettingsCard({
    required this.title,
    required this.icon,
    this.subtitle,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 12.w, bottom: 12.h),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  icon,
                  color: Theme.of(context).colorScheme.primary,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (subtitle != null) ...[
                      SizedBox(height: 2.h),
                      Text(
                        subtitle!,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
            side: BorderSide(
              color: Theme.of(context).dividerColor.withOpacity(0.1),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: Column(children: children),
          ),
        ),
      ],
    );
  }
}

class _ThemeSelectionTile extends StatelessWidget {
  const _ThemeSelectionTile();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        return ExpansionTile(
          leading: Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: Colors.amber.shade50,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.brightness_6_rounded,
              color: Colors.amber.shade700,
              size: 24.sp,
            ),
          ),
          title: Text(
            'المظهر',
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            _getThemeName(state.themeMode),
            style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade600),
          ),
          children: [
            _ThemeOption(
              icon: Icons.wb_sunny_rounded,
              title: 'فاتح',
              value: ThemeMode.light,
              groupValue: state.themeMode,
              onChanged: (value) =>
                  context.read<ThemeCubit>().changeTheme(value!),
            ),
            _ThemeOption(
              icon: Icons.nights_stay_rounded,
              title: 'داكن',
              value: ThemeMode.dark,
              groupValue: state.themeMode,
              onChanged: (value) =>
                  context.read<ThemeCubit>().changeTheme(value!),
            ),
            _ThemeOption(
              icon: Icons.phone_android_rounded,
              title: 'إعدادات النظام',
              value: ThemeMode.system,
              groupValue: state.themeMode,
              onChanged: (value) =>
                  context.read<ThemeCubit>().changeTheme(value!),
            ),
          ],
        );
      },
    );
  }

  String _getThemeName(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'فاتح';
      case ThemeMode.dark:
        return 'داكن';
      case ThemeMode.system:
        return 'إعدادات النظام';
    }
  }
}

class _ThemeOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final ThemeMode value;
  final ThemeMode groupValue;
  final ValueChanged<ThemeMode?> onChanged;

  const _ThemeOption({
    required this.icon,
    required this.title,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = value == groupValue;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: isSelected
            ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isSelected
              ? Theme.of(context).colorScheme.primary
              : Colors.transparent,
          width: 1.5,
        ),
      ),
      child: RadioListTile<ThemeMode>(
        value: value,
        groupValue: groupValue,
        onChanged: onChanged,
        title: Row(
          children: [
            Icon(
              icon,
              size: 20.sp,
              color: isSelected
                  ? Theme.of(context).colorScheme.primary
                  : Colors.grey.shade600,
            ),
            SizedBox(width: 12.w),
            Text(
              title,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
        activeColor: Theme.of(context).colorScheme.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    );
  }
}

class _ModernLanguageTile extends StatelessWidget {
  final String flag;
  final String name;
  final String englishName;
  final bool isDownloaded;
  final bool isInProgress;
  final VoidCallback onDownload;
  final VoidCallback onDelete;

  const _ModernLanguageTile({
    required this.flag,
    required this.name,
    required this.englishName,
    required this.isDownloaded,
    required this.isInProgress,
    required this.onDownload,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: isDownloaded
            ? Colors.green.shade50.withOpacity(0.3)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isDownloaded ? Colors.green.shade200 : Colors.transparent,
          width: 1,
        ),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        leading: Container(
          width: 48.w,
          height: 48.w,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Center(
            child: Text(flag, style: TextStyle(fontSize: 28.sp)),
          ),
        ),
        title: Text(
          name,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
        ),
        subtitle: Row(
          children: [
            Text(
              englishName,
              style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade600),
            ),
            if (isDownloaded) ...[
              SizedBox(width: 8.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      size: 12.sp,
                      color: Colors.green.shade700,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      'محملة',
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: Colors.green.shade700,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
        trailing: isInProgress
            ? SizedBox(
                width: 28.w,
                height: 28.w,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation(
                    Theme.of(context).colorScheme.primary,
                  ),
                ),
              )
            : isDownloaded
            ? IconButton(
                icon: Icon(Icons.delete_rounded, color: Colors.red.shade400),
                onPressed: onDelete,
                tooltip: 'حذف',
              )
            : Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: IconButton(
                  icon: Icon(
                    Icons.download_rounded,
                    color: Colors.white,
                    size: 20.sp,
                  ),
                  onPressed: onDownload,
                  tooltip: 'تنزيل (~45 MB)',
                ),
              ),
      ),
    );
  }
}

class _ModernListTile extends StatelessWidget {
  final Widget leading;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;

  const _ModernListTile({
    required this.leading,
    required this.title,
    this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      leading: leading,
      title: Text(
        title,
        style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade600),
            )
          : null,
      onTap: onTap,
      trailing: onTap != null
          ? Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16.sp,
              color: Colors.grey.shade400,
            )
          : null,
    );
  }
}

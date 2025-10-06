import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_offline_ml/feature/text_translation/cubit/translation_cubit.dart';
import '../../../../core/theme/cubit/theme_cubit.dart';
import '../cubit/settings_cubit.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: BlocListener<SettingsCubit, SettingsState>(
        listener: (context, state) {
          if (state is SettingsError) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.redAccent,
                ),
              );
          }
        },
        child: ListView(
          padding: EdgeInsets.all(16.w),
          children: const [
            _GeneralSettingsSection(),
            SizedBox(height: 24),
            _LanguageManagementSection(),
            SizedBox(height: 24),
            _DataManagementSection(),
          ],
        ),
      ),
    );
  }
}

// --- Sections ---

class _GeneralSettingsSection extends StatelessWidget {
  const _GeneralSettingsSection();

  @override
  Widget build(BuildContext context) {
    return const _SettingsCard(
      title: 'عام',
      icon: Icons.tune,
      children: [_ThemeSelectionTile()],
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
          return const Center(child: CircularProgressIndicator());
        }
        if (state is SettingsLoaded) {
          return _SettingsCard(
            title: 'إدارة حزم اللغات',
            icon: Icons.language,
            children: state.allAvailableModels.keys.map((code) {
              final name = state.allAvailableModels[code]!;
              final isDownloaded = state.downloadedModels.contains(code);
              final isInProgress = state.modelsInProgress.contains(code);
              return _LanguageModelTile(
                name: name,
                isDownloaded: isDownloaded,
                isInProgress: isInProgress,
                onDownload: () =>
                    context.read<SettingsCubit>().downloadModel(code),
                onDelete: () => context.read<SettingsCubit>().deleteModel(code),
              );
            }).toList(),
          );
        }
        return const SizedBox.shrink(); // Hide if not loaded
      },
    );
  }
}

class _DataManagementSection extends StatelessWidget {
  const _DataManagementSection();

  @override
  Widget build(BuildContext context) {
    return _SettingsCard(
      title: 'إدارة البيانات',
      icon: Icons.storage,
      children: [
        ListTile(
          leading: const Icon(Icons.delete_sweep_outlined),
          title: const Text('مسح سجل الترجمة'),
          subtitle: const Text('سيتم حذف جميع أنواع السجل'),
          onTap: () => _showClearHistoryConfirmation(context),
        ),
      ],
    );
  }

  void _showClearHistoryConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: const Text(
          'هل أنت متأكد من رغبتك في مسح سجل الترجمة بالكامل؟ لا يمكن التراجع عن هذا الإجراء.',
        ),
        actions: [
          TextButton(
            child: const Text('إلغاء'),
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
          FilledButton(
            child: const Text('مسح'),
            onPressed: () {
              // Clear history from all relevant cubits
              context.read<TranslationCubit>().clearHistory();

              Navigator.of(dialogContext).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم مسح السجل بنجاح')),
              );
            },
          ),
        ],
      ),
    );
  }
}

// --- Reusable Widgets ---

class _SettingsCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _SettingsCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 8.0, bottom: 8.0),
          child: Row(
            children: [
              Icon(icon, color: theme.colorScheme.primary, size: 20),
              const SizedBox(width: 8),
              Text(title, style: theme.textTheme.titleLarge),
            ],
          ),
        ),
        Card(child: Column(children: children)),
      ],
    );
  }
}

class _ThemeSelectionTile extends StatelessWidget {
  const _ThemeSelectionTile();

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      leading: const Icon(Icons.brightness_6_outlined),
      title: const Text('المظهر'),
      subtitle: Text(context.watch<ThemeCubit>().state.themeMode.name),
      children: [
        BlocBuilder<ThemeCubit, ThemeState>(
          builder: (context, state) {
            return Column(
              children: [
                RadioListTile<ThemeMode>(
                  title: const Text('فاتح'),
                  value: ThemeMode.light,
                  groupValue: state.themeMode,
                  onChanged: (value) =>
                      context.read<ThemeCubit>().changeTheme(value!),
                ),
                RadioListTile<ThemeMode>(
                  title: const Text('داكن'),
                  value: ThemeMode.dark,
                  groupValue: state.themeMode,
                  onChanged: (value) =>
                      context.read<ThemeCubit>().changeTheme(value!),
                ),
                RadioListTile<ThemeMode>(
                  title: const Text('إعدادات النظام'),
                  value: ThemeMode.system,
                  groupValue: state.themeMode,
                  onChanged: (value) =>
                      context.read<ThemeCubit>().changeTheme(value!),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _LanguageModelTile extends StatelessWidget {
  final String name;
  final bool isDownloaded;
  final bool isInProgress;
  final VoidCallback onDownload;
  final VoidCallback onDelete;

  const _LanguageModelTile({
    required this.name,
    required this.isDownloaded,
    required this.isInProgress,
    required this.onDownload,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(name),
      subtitle: Text(isDownloaded ? 'محملة' : 'غير محملة'),
      trailing: isInProgress
          ? const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            )
          : isDownloaded
          ? IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
              onPressed: onDelete,
              tooltip: 'حذف',
            )
          : IconButton(
              icon: Icon(
                Icons.download_for_offline_outlined,
                color: Theme.of(context).primaryColor,
              ),
              onPressed: onDownload,
              tooltip: 'تنزيل',
            ),
    );
  }
}

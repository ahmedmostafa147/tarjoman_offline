import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../core/models/translation_model.dart';
import '../../core/constants/supported_languages.dart';
import '../setting/widget/history_list_view.dart';
import '../text_translation/cubit/translation_cubit.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    // Add listener to rebuild the app bar action when tab changes
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textHistory = context.select(
      (TranslationCubit cubit) => (cubit.state is TranslationLoaded)
          ? (cubit.state as TranslationLoaded).history
          : <TranslationModel>[],
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('سجل الترجمات'),
        actions: [
          if (_isClearable(_tabController.index, textHistory))
            IconButton(
              icon: const Icon(Icons.clear_all),
              tooltip: 'مسح هذا السجل',
              onPressed: () =>
                  _showClearConfirmation(context, _tabController.index),
            ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.text_fields), text: 'نص'),
            Tab(icon: Icon(Icons.record_voice_over_outlined), text: 'صوت'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Text History
          HistoryListView<TranslationModel>(
            items: textHistory,
            itemBuilder: (context, item) => HistoryItemCard(item: item),
          ),

          HistoryListView<TranslationModel>(
            items: textHistory,
            itemBuilder: (context, item) => HistoryItemCard(item: item),
          ),
        ],
      ),
    );
  }

  bool _isClearable(int tabIndex, List<TranslationModel> text) {
    if (tabIndex == 0 && text.isNotEmpty) return true;

    return false;
  }

  void _showClearConfirmation(BuildContext context, int tabIndex) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: const Text('هل أنت متأكد من مسح هذا السجل؟'),
        actions: [
          TextButton(
            child: const Text('إلغاء'),
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
          FilledButton(
            child: const Text('مسح'),
            onPressed: () {
              if (tabIndex == 0) {
                context.read<TranslationCubit>().clearHistory();
              }
            },
          ),
        ],
      ),
    );
  }
}

class HistoryItemCard extends StatelessWidget {
  final TranslationModel item;
  const HistoryItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sourceLang = SupportedLanguages.getLanguageByCode(
      item.sourceLanguage,
    );
    final targetLang = SupportedLanguages.getLanguageByCode(
      item.targetLanguage,
    );

    return Card(
      margin: EdgeInsets.symmetric(vertical: 6.h),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with languages and date
            Row(
              children: [
                Text(
                  '${sourceLang.flag} ➔ ${targetLang.flag}',
                  style: TextStyle(fontSize: 16.sp),
                ),
                const Spacer(),
                Text(
                  DateFormat('d MMM, hh:mm a').format(item.createdAt),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
            const Divider(height: 16),
            // Original Text
            Text(
              item.sourceText,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.textTheme.bodySmall?.color,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 8.h),
            // Translated Text
            Text(
              item.translatedText,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

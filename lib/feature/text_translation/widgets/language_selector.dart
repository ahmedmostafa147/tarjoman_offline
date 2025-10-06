import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/supported_languages.dart';

class LanguageHeader extends StatelessWidget {
  final String sourceLanguage;
  final String targetLanguage;
  final List<String> downloadedModels;
  final List<String> downloadingModels;
  final Function(String) onSourceChanged;
  final Function(String) onTargetChanged;
  final VoidCallback onSwitch;
  final Function(String) onDownload;
  final Color themeColor;

  const LanguageHeader({
    super.key,
    required this.sourceLanguage,
    required this.targetLanguage,
    required this.downloadedModels,
    required this.downloadingModels,
    required this.onSourceChanged,
    required this.onTargetChanged,
    required this.onSwitch,
    required this.onDownload,
    required this.themeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          children: [
            Expanded(
              child: _buildLanguageButton(context, sourceLanguage, true),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: IconButton(
                onPressed: onSwitch,
                icon: Icon(Icons.swap_horiz, size: 28.w, color: themeColor),
              ),
            ),
            Expanded(
              child: _buildLanguageButton(context, targetLanguage, false),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageButton(BuildContext context, String languageCode, bool isSource) {
    final language = SupportedLanguages.getLanguageByCode(languageCode);
    return OutlinedButton(
      onPressed: () => _showLanguagePicker(context, isSource),
      style: OutlinedButton.styleFrom(
         padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(language.flag, style: TextStyle(fontSize: 20.sp)),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              language.name,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: Theme.of(context).textTheme.bodyLarge?.color,
              ),
            ),
          ),
          Icon(Icons.keyboard_arrow_down, size: 20.w, color: Colors.grey[600]),
        ],
      ),
    );
  }

  void _showLanguagePicker(BuildContext context, bool isSource) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.5,
        maxChildSize: 0.8,
        builder: (_, scrollController) => Container(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isSource ? 'اختر اللغة المصدر' : 'اختر اللغة الهدف',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: 16.h),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  children: SupportedLanguages.languages.map((language) {
                    final isDownloaded = downloadedModels.contains(language.code);
                    final isDownloading = downloadingModels.contains(language.code);
                    return ListTile(
                      leading: Text(language.flag, style: TextStyle(fontSize: 24.sp)),
                      title: Text(language.name),
                      subtitle: Text(language.englishName),
                      trailing: isDownloading
                          ? SizedBox(width: 20.w, height: 20.h, child: const CircularProgressIndicator())
                          : isDownloaded
                              ? Icon(Icons.check_circle, color: Colors.green[600])
                              : IconButton(
                                  icon: const Icon(Icons.download_for_offline),
                                  onPressed: () => onDownload(language.code),
                                ),
                      onTap: () {
                        if (isSource) {
                          onSourceChanged(language.code);
                        } else {
                          onTargetChanged(language.code);
                        }
                        Navigator.pop(context);
                      },
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


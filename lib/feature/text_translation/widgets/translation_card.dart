// lib/feature/text_translation/widgets/translation_output_card.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/supported_languages.dart';

class TranslationOutputCard extends StatelessWidget {
  final String sourceText;
  final String translatedText;
  final String targetLanguage;
  final Function(String) onSpeak;

  const TranslationOutputCard({
    super.key,
    required this.sourceText,
    required this.translatedText,
    required this.targetLanguage,
    required this.onSpeak,
  });

  @override
  Widget build(BuildContext context) {
    final language = SupportedLanguages.getLanguageByCode(targetLanguage);
    final bool hasTranslation = translatedText.isNotEmpty;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            child: Row(
              children: [
                Text(language.flag, style: TextStyle(fontSize: 20.sp)),
                SizedBox(width: 8.w),
                Text(
                  language.name,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
          // Translated Text
          Padding(
            padding: EdgeInsets.all(16.w),
            child: SelectableText(
              hasTranslation ? translatedText : 'الترجمة...',
              style: TextStyle(
                fontSize: 18.sp,
                height: 1.5,
                color: hasTranslation ? null : Colors.grey.shade500,
              ),
              textDirection: language.isRTL ? TextDirection.rtl : TextDirection.ltr,
            ),
          ),
          // Action Buttons
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: hasTranslation ? () => onSpeak(translatedText) : null,
                  icon: const Icon(Icons.volume_up),
                  tooltip: 'نطق',
                ),
                IconButton(
                  onPressed: hasTranslation
                      ? () {
                          Clipboard.setData(ClipboardData(text: translatedText));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('تم النسخ إلى الحافظة')),
                          );
                        }
                      : null,
                  icon: const Icon(Icons.copy),
                  tooltip: 'نسخ',
                ),
                IconButton(
                  onPressed: hasTranslation
                      ? () {
                          Share.share('"$sourceText" -> "$translatedText"\n\nTranslated with Offline Translator');
                        }
                      : null,
                  icon: const Icon(Icons.share),
                  tooltip: 'مشاركة',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
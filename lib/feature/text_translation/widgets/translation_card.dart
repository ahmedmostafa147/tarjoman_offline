import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/supported_languages.dart';

class TranslationCard extends StatelessWidget {
  final String sourceText;
  final String translatedText;
  final String targetLanguage;

  const TranslationCard({
    super.key,
    required this.sourceText,
    required this.translatedText,
    required this.targetLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final language = SupportedLanguages.getLanguageByCode(targetLanguage);
    
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                const Spacer(),
                Icon(
                  Icons.check_circle,
                  color: Theme.of(context).colorScheme.primary,
                  size: 20.w,
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.w),
            child: SelectableText(
              translatedText,
              style: TextStyle(fontSize: 18.sp, height: 1.5),
              textDirection: language.isRTL ? TextDirection.rtl : TextDirection.ltr,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: translatedText));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('تم النسخ إلى الحافظة')),
                    );
                  },
                  icon: const Icon(Icons.copy),
                  tooltip: 'نسخ',
                ),
                IconButton(
                  onPressed: () {
                    Share.share('"$sourceText" -> "$translatedText"\n\nTranslated with Offline Translator');
                  },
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


// lib/feature/voice_translation/widgets/language_panel.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LanguagePanel extends StatelessWidget {
  final String languageName;
  final String text;
  final bool isSource;

  const LanguagePanel({
    super.key,
    required this.languageName,
    required this.text,
    this.isSource = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final alignment = isSource ? CrossAxisAlignment.start : CrossAxisAlignment.end;
    final textColor = isSource ? colorScheme.onSurface : colorScheme.onPrimaryContainer;
    final backgroundColor = isSource ? theme.scaffoldBackgroundColor : colorScheme.primaryContainer;
    
    return Expanded(
      child: Container(
        width: double.infinity,
        color: backgroundColor,
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: alignment,
          children: [
            Text(
              languageName,
              style: theme.textTheme.titleMedium?.copyWith(
                color: textColor.withOpacity(0.7),
              ),
            ),
            SizedBox(height: 12.h),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  text.isEmpty ? '...' : text,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.w500
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
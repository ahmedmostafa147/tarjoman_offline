// lib/feature/translator/screen/translator_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tarjoman_offline/core/constants/app_constants.dart';
import 'package:tarjoman_offline/feature/text_translation/cubit/translation_cubit.dart';
import 'package:tarjoman_offline/feature/text_translation/widgets/language_selector.dart';
import 'package:tarjoman_offline/feature/voice_translation/cubit/translator_cubit.dart';

class TranslatorScreen extends StatelessWidget {
  const TranslatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("المترجم الصوتي")),
      body: BlocBuilder<TranslatorCubit, TranslatorState>(
        builder: (context, state) {
          return Padding(
            padding: EdgeInsets.all(AppConstants.padding.w),
            child: Column(
              children: [
                // Re-using the same language header!
                LanguageHeader(
                  sourceLanguage: state.sourceLanguage,
                  targetLanguage: state.targetLanguage,
                  // We get the models from TranslationCubit to pass them down
                  downloadedModels: context.select(
                    (TranslationCubit c) =>
                        (c.state as TranslationLoaded).downloadedModels,
                  ),
                  downloadingModels: context.select(
                    (TranslationCubit c) =>
                        (c.state as TranslationLoaded).downloadingModels,
                  ),
                  onSourceChanged: (lang) =>
                      context.read<TranslatorCubit>().setSourceLanguage(lang),
                  onTargetChanged: (lang) =>
                      context.read<TranslatorCubit>().setTargetLanguage(lang),
                  onSwitch: () =>
                      context.read<TranslatorCubit>().switchLanguages(),
                  onDownload: (lang) => context
                      .read<TranslationCubit>()
                      .downloadLanguageModel(lang),
                  themeColor: Theme.of(context).colorScheme.primary,
                ),
                SizedBox(height: 24.h),

                // Display for original and translated text
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _TextDisplay(
                        label: "النص الأصلي",
                        text: state.originalText,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 20.h),
                        child: Icon(
                          Icons.arrow_downward_rounded,
                          color: Colors.grey.shade400,
                        ),
                      ),
                      _TextDisplay(
                        label: "الترجمة",
                        text: state.translatedText,
                        isTranslated: true,
                      ),
                    ],
                  ),
                ),

                // Listening button
                _ListenButton(
                  isListening: state.isListening,
                  onTap: () =>
                      context.read<TranslatorCubit>().toggleListening(),
                ),
                SizedBox(height: 20.h),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TextDisplay extends StatelessWidget {
  final String label;
  final String text;
  final bool isTranslated;

  const _TextDisplay({
    required this.label,
    required this.text,
    this.isTranslated = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          label,
          style: theme.textTheme.titleMedium?.copyWith(
            color: Colors.grey.shade500,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          text.isEmpty ? '...' : text,
          textAlign: TextAlign.center,
          style: isTranslated
              ? theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                )
              : theme.textTheme.headlineSmall,
        ),
      ],
    );
  }
}

class _ListenButton extends StatelessWidget {
  final bool isListening;
  final VoidCallback onTap;

  const _ListenButton({required this.isListening, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 40.r,
        backgroundColor: isListening
            ? Colors.red.shade100
            : Theme.of(context).colorScheme.primary.withOpacity(0.1),
        child: Icon(
          isListening ? Icons.stop_rounded : Icons.mic_none_rounded,
          size: 40.sp,
          color: isListening
              ? Colors.red.shade700
              : Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}

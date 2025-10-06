// lib/feature/text_translation/screens/text_translation_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tarjoman_offline/feature/text_translation/widgets/translation_card.dart'
    show TranslationOutputCard;

import '../../../core/constants/app_constants.dart';
import '../cubit/translation_cubit.dart';
import '../widgets/input_section.dart';
import '../widgets/language_selector.dart';

class TextTranslationScreen extends StatefulWidget {
  const TextTranslationScreen({super.key});

  @override
  State<TextTranslationScreen> createState() => _TextTranslationScreenState();
}

class _TextTranslationScreenState extends State<TextTranslationScreen>
    with AutomaticKeepAliveClientMixin {
  final TextEditingController _textController = TextEditingController();

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      appBar: AppBar(title: const Text('ترجمة نص'), centerTitle: true),
      body: BlocBuilder<TranslationCubit, TranslationState>(
        builder: (context, state) {
          if (state is! TranslationLoaded) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: EdgeInsets.all(AppConstants.padding.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                LanguageHeader(
                  sourceLanguage: state.sourceLanguage,
                  targetLanguage: state.targetLanguage,
                  downloadedModels: state.downloadedModels,
                  downloadingModels: state.downloadingModels,
                  onSourceChanged: (lang) =>
                      context.read<TranslationCubit>().setSourceLanguage(lang),
                  onTargetChanged: (lang) =>
                      context.read<TranslationCubit>().setTargetLanguage(lang),
                  onSwitch: () {
                    final currentText = _textController.text;
                    context.read<TranslationCubit>().switchLanguages();
                    _textController.text = state.translatedText;
                    if (currentText.isNotEmpty) {
                      context.read<TranslationCubit>().translateText(
                        state.translatedText,
                      );
                    }
                  },
                  onDownload: (lang) => context
                      .read<TranslationCubit>()
                      .downloadLanguageModel(lang),
                  themeColor: Theme.of(context).colorScheme.primary,
                ),
                SizedBox(height: 20.h),
                InputSection(
                  controller: _textController,
                  onTranslate: (text) {
                    context.read<TranslationCubit>().translateText(text);
                  },
                ),
                SizedBox(height: 20.h),
                TranslationOutputCard(
                  sourceText: _textController.text,
                  translatedText: state.translatedText,
                  targetLanguage: state.targetLanguage,
                  onSpeak: (text) {
                    context.read<TranslationCubit>().speak(
                      text,
                      state.targetLanguage,
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }
}

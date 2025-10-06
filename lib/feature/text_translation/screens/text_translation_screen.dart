import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_constants.dart';
import '../cubit/translation_cubit.dart';
import '../widgets/input_section.dart';
import '../widgets/language_selector.dart';
import '../widgets/translation_card.dart';

class TextTranslationScreen extends StatefulWidget {
  const TextTranslationScreen({super.key});

  @override
  State<TextTranslationScreen> createState() => _TextTranslationScreenState();
}

class _TextTranslationScreenState extends State<TextTranslationScreen> with AutomaticKeepAliveClientMixin {
  final TextEditingController _textController = TextEditingController();

  @override
  bool get wantKeepAlive => true;
  
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('ترجمة نص'),
        centerTitle: true,
      ),
      body: BlocConsumer<TranslationCubit, TranslationState>(
        listener: (context, state) {
          if (state is TranslationError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          if (state is! TranslationLoaded) {
            return const Center(child: CircularProgressIndicator());
          }
          return SingleChildScrollView(
            padding: EdgeInsets.all(AppConstants.padding.w),
            child: Column(
              children: [
                LanguageHeader(
                  sourceLanguage: state.sourceLanguage,
                  targetLanguage: state.targetLanguage,
                  downloadedModels: state.downloadedModels,
                  downloadingModels: state.downloadingModels,
                  onSourceChanged: (lang) => context.read<TranslationCubit>().setSourceLanguage(lang),
                  onTargetChanged: (lang) => context.read<TranslationCubit>().setTargetLanguage(lang),
                  onSwitch: () => context.read<TranslationCubit>().switchLanguages(),
                  onDownload: (lang) => context.read<TranslationCubit>().downloadLanguageModel(lang),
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
                if (state.translatedText.isNotEmpty)
                  TranslationCard(
                    sourceText: _textController.text,
                    translatedText: state.translatedText,
                    targetLanguage: state.targetLanguage,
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


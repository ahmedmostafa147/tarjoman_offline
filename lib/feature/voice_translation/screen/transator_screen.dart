// lib/feature/voice_translation/screen/transator_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tarjoman_offline/core/constants/supported_languages.dart';
import 'package:tarjoman_offline/feature/voice_translation/cubit/translator_cubit.dart';
import 'package:tarjoman_offline/feature/voice_translation/widget/animated_mic_button.dart';
import 'package:tarjoman_offline/feature/voice_translation/widget/language_panel.dart';

class TranslatorScreen extends StatelessWidget {
  const TranslatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TranslatorCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("المترجم الصوتي"),
        actions: [
          IconButton(
            icon: const Icon(Icons.swap_horiz),
            onPressed: cubit.switchLanguages,
            tooltip: 'تبديل اللغات',
          ),
          SizedBox(width: 8.w),
        ],
      ),
      body: BlocBuilder<TranslatorCubit, TranslatorState>(
        builder: (context, state) {
          final sourceLang = SupportedLanguages.getLanguageByCode(
            state.sourceLanguage,
          );
          final targetLang = SupportedLanguages.getLanguageByCode(
            state.targetLanguage,
          );

          return Stack(
            children: [
              Column(
                children: [
                  LanguagePanel(
                    languageName: sourceLang.name,
                    text: state.originalText,
                    isSource: true,
                  ),
                  LanguagePanel(
                    languageName: targetLang.name,
                    text: state.translatedText,
                  ),
                ],
              ),
              // Mic Button positioned at the bottom center
              Positioned(
                bottom: 30.h,
                left: 0,
                right: 0,
                child: Center(
                  child: AnimatedMicButton(
                    isListening: state.isListening,
                    onTap: cubit.toggleListening,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

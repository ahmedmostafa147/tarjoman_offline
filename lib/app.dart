// lib/app.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_offline_ml/feature/setting/cubit/settings_cubit.dart';
import 'package:test_offline_ml/feature/splash_screen/cubit/splash_cubit.dart';
import 'package:test_offline_ml/feature/splash_screen/screen/splash_screen.dart';
import 'package:test_offline_ml/feature/text_translation/cubit/translation_cubit.dart';
import 'package:test_offline_ml/feature/voice_translation/cubit/translator_cubit.dart'; // <-- إضافة جديدة
import 'core/theme/cubit/theme_cubit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'shared/widgets/main_navigation.dart';
import 'service_locator.dart';

class TranslatorApp extends StatelessWidget {
  const TranslatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<ThemeCubit>()),
        BlocProvider(create: (context) => getIt<TranslationCubit>()),
        BlocProvider(create: (context) => getIt<TranslatorCubit>()),
        BlocProvider(create: (context) => getIt<SettingsCubit>()),
        BlocProvider(
          create: (context) => getIt<SplashCubit>(),
        ), // <-- إضافة جديدة
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return BlocBuilder<ThemeCubit, ThemeState>(
            builder: (context, state) {
              return MaterialApp(
                title: 'Offline Translator',
                theme: state.themeData,
                darkTheme: state.darkThemeData,
                themeMode: state.themeMode,
                home: child,
                debugShowCheckedModeBanner: false,
              );
            },
          );
        },
        child: const SplashScreen(),
      ),
    );
  }
}

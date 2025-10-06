// lib/service_locator.dart

import 'package:get_it/get_it.dart';
import 'package:test_offline_ml/core/services/speect_to_text_service.dart';
import 'package:test_offline_ml/feature/setting/cubit/settings_cubit.dart';
import 'package:test_offline_ml/feature/splash_screen/cubit/splash_cubit.dart';
import 'package:test_offline_ml/feature/text_translation/cubit/translation_cubit.dart';
import 'package:test_offline_ml/feature/voice_translation/cubit/translator_cubit.dart'; // <-- إضافة جديدة
import 'core/theme/cubit/theme_cubit.dart';
import 'core/services/storage_service.dart';
import 'core/services/translation_service.dart';

final getIt = GetIt.instance;

Future<void> setupLocator() async {
  // --- SERVICES ---
  getIt.registerLazySingleton<StorageService>(() => StorageService());
  getIt.registerLazySingleton<TranslationService>(
    () => TranslationService(getIt<StorageService>()),
  );
  // Register the new service
  getIt.registerLazySingleton<SpeechToTextService>(() => SpeechToTextService()); // <-- إضافة جديدة

  // --- CUBITS ---
  getIt.registerFactory<ThemeCubit>(() => ThemeCubit(getIt<StorageService>()));

  getIt.registerFactory<TranslationCubit>(
    () => TranslationCubit(getIt<TranslationService>(), getIt<StorageService>()),
  );
  getIt.registerFactory<SplashCubit>( // <-- إضافة جديدة
  () => SplashCubit(getIt<TranslationService>(), getIt<SpeechToTextService>()),
);
  
  // Register the TranslatorCubit
  getIt.registerFactory<TranslatorCubit>( // <-- إضافة جديدة
    () => TranslatorCubit(getIt<TranslationService>(), getIt<StorageService>(), getIt<SpeechToTextService>()),
  );

  getIt.registerFactory<SettingsCubit>(
    () => SettingsCubit(getIt<TranslationService>(), getIt<StorageService>()),
  );

  // Initialize services that need it
  await getIt<StorageService>().init();
  await getIt<TranslationService>().initializeModelsStream();
}
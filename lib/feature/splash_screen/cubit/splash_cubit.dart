
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_offline_ml/core/constants/app_constants.dart';
import 'package:test_offline_ml/core/services/speect_to_text_service.dart';
import 'package:test_offline_ml/core/services/translation_service.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final TranslationService _translationService;
  final SpeechToTextService _speechService;

  SplashCubit(this._translationService, this._speechService)
      : super(const SplashState()) {
    runSystemChecks();
  }

  Future<void> runSystemChecks() async {
    final checks = [
      const SystemCheckResult(name: 'فحص صلاحيات الميكروفون...'),
      const SystemCheckResult(name: 'تهيئة خدمة التعرف الصوتي...'),
      const SystemCheckResult(name: 'التحقق من حزم اللغات الأساسية...'),
    ];
    emit(state.copyWith(checkResults: checks));

    await Future.delayed(const Duration(milliseconds: 500));

    // --- Check 1: Permissions & STT Service ---
    final locales = await _speechService.initialize();
    _updateCheckStatus(0, locales.isNotEmpty ? CheckStatus.success : CheckStatus.failure);
    _updateCheckStatus(1, locales.isNotEmpty ? CheckStatus.success : CheckStatus.failure);
    if (locales.isEmpty) {
      emit(state.copyWith(status: SplashStatus.needsSetup));
      return;
    }

    await Future.delayed(const Duration(milliseconds: 500));

    // --- Check 2: Default Models ---
    final enDownloaded = await _translationService.isModelDownloaded(AppConstants.defaultSourceLanguage);
    final arDownloaded = await _translationService.isModelDownloaded(AppConstants.defaultTargetLanguage);
    _updateCheckStatus(2, enDownloaded && arDownloaded ? CheckStatus.success : CheckStatus.failure);

    await Future.delayed(const Duration(milliseconds: 800));

    // --- Final Decision ---
    if (enDownloaded && arDownloaded) {
      emit(state.copyWith(status: SplashStatus.ready, canNavigate: true));
    } else {
      emit(state.copyWith(status: SplashStatus.needsSetup));
    }
  }

  void _updateCheckStatus(int index, CheckStatus status) {
    final updatedChecks = List<SystemCheckResult>.from(state.checkResults);
    updatedChecks[index] = SystemCheckResult(name: updatedChecks[index].name, status: status);
    emit(state.copyWith(checkResults: updatedChecks));
  }
}
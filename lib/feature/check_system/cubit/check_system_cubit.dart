import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_offline_ml/core/constants/app_constants.dart';
import 'package:test_offline_ml/core/services/speech_to_text_service.dart';
import 'package:test_offline_ml/core/services/translation_service.dart';

part 'check_system_state.dart';

class CheckSystemCubit extends Cubit<CheckSystemState> {
  final TranslationService _translationService;
  final SpeechToTextService _speechService;

  CheckSystemCubit(this._translationService, this._speechService)
    : super(const CheckSystemState()) {
    runSystemChecks();
  }

  Future<void> runSystemChecks() async {
    final checks = [
      const SystemCheckResult(
        name: 'فحص صلاحيات الميكروفون',
        failureDescription: 'التطبيق يحتاج لصلاحية الميكروفون للترجمة الصوتية.',
        solution: 'يرجى منح الصلاحية عند طلبها أو من إعدادات التطبيق.',
      ),
      const SystemCheckResult(
        name: 'التحقق من حزم اللغات الأساسية',
        failureDescription:
            'لغات الترجمة الافتراضية (الإنجليزية والعربية) غير محملة.',
        solution: 'سيتم توجيهك للإعدادات لتحميلها.',
      ),
    ];
    emit(state.copyWith(checkResults: checks));
    await Future.delayed(const Duration(milliseconds: 500));

    // --- Check 1: Permissions & STT Service ---
    final locales = await _speechService.initialize();
    _updateCheckStatus(
      0,
      locales.isNotEmpty ? CheckStatus.success : CheckStatus.failure,
    );

    if (locales.isEmpty) {
      emit(state.copyWith(status: CheckSystemStatus.needsSetup));
      return;
    }
    await Future.delayed(const Duration(milliseconds: 500));

    // --- Check 2: Default Models ---
    final enDownloaded = await _translationService.isModelDownloaded(
      AppConstants.defaultSourceLanguage,
    );
    final arDownloaded = await _translationService.isModelDownloaded(
      AppConstants.defaultTargetLanguage,
    );
    _updateCheckStatus(
      1,
      enDownloaded && arDownloaded ? CheckStatus.success : CheckStatus.failure,
    );
    await Future.delayed(const Duration(milliseconds: 800));

    // --- Final Decision ---
    if (enDownloaded && arDownloaded) {
      emit(state.copyWith(status: CheckSystemStatus.ready));
    } else {
      emit(state.copyWith(status: CheckSystemStatus.needsSetup));
    }
  }

  void _updateCheckStatus(int index, CheckStatus status) {
    final updatedChecks = List<SystemCheckResult>.from(state.checkResults);
    updatedChecks[index] = updatedChecks[index].copyWith(status: status);
    emit(state.copyWith(checkResults: updatedChecks));
  }
}

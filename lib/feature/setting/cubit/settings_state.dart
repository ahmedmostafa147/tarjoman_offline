part of 'settings_cubit.dart';

abstract class SettingsState {}

class SettingsInitial extends SettingsState {}

class SettingsLoading extends SettingsState {}

class SettingsError extends SettingsState {
  final String message;
  SettingsError(this.message);
}

class SettingsLoaded extends SettingsState {
  // All available languages for download.
  final Map<String, String> allAvailableModels;
  // List of BCP-47 codes for downloaded models.
  final List<String> downloadedModels;
  // A set of BCP-47 codes for models currently being downloaded/deleted.
  final Set<String> modelsInProgress;

  SettingsLoaded({
    required this.allAvailableModels,
    required this.downloadedModels,
    this.modelsInProgress = const {},
  });

  SettingsLoaded copyWith({
    List<String>? downloadedModels,
    Set<String>? modelsInProgress,
  }) {
    return SettingsLoaded(
      allAvailableModels: allAvailableModels,
      downloadedModels: downloadedModels ?? this.downloadedModels,
      modelsInProgress: modelsInProgress ?? this.modelsInProgress,
    );
  }
}

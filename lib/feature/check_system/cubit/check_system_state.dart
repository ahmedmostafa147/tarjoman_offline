// lib/feature/splash/cubit/splash_state.dart

part of 'check_system_cubit.dart';

enum CheckStatus { success, failure, checking }

class SystemCheckResult extends Equatable {
  final String name;
  final CheckStatus status;
  final String? failureDescription;
  final String? solution;

  const SystemCheckResult({
    required this.name,
    this.status = CheckStatus.checking,
    this.failureDescription,
    this.solution,
  });

  SystemCheckResult copyWith({
    CheckStatus? status,
  }) {
    return SystemCheckResult(
      name: name,
      status: status ?? this.status,
      failureDescription: failureDescription,
      solution: solution,
    );
  }

  @override
  List<Object?> get props => [name, status, failureDescription, solution];
}

enum CheckSystemStatus { checking, ready, needsSetup }

class CheckSystemState extends Equatable {
  final CheckSystemStatus status;
  final List<SystemCheckResult> checkResults;

  const CheckSystemState({
    this.status = CheckSystemStatus.checking,
    this.checkResults = const [],
  });

  CheckSystemState copyWith({
    CheckSystemStatus? status,
    List<SystemCheckResult>? checkResults,
  }) {
    return CheckSystemState(
      status: status ?? this.status,
      checkResults: checkResults ?? this.checkResults,
    );
  }

  // Helper to get only failed checks for the setup screen
  List<SystemCheckResult> get failedChecks =>
      checkResults.where((c) => c.status == CheckStatus.failure).toList();

  @override
  List<Object> get props => [status, checkResults];
}
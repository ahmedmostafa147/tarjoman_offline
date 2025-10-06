// lib/feature/splash/cubit/splash_state.dart

part of 'splash_cubit.dart';
enum CheckStatus { success, failure, checking }

class SystemCheckResult extends Equatable {
  final String name;
  final CheckStatus status;

  const SystemCheckResult({required this.name, this.status = CheckStatus.checking});

  @override
  List<Object> get props => [name, status];
}

// الحالة العامة للشاشة
enum SplashStatus { checking, ready, needsSetup }

class SplashState extends Equatable {
  final SplashStatus status;
  final List<SystemCheckResult> checkResults;
  final bool canNavigate;

  const SplashState({
    this.status = SplashStatus.checking,
    this.checkResults = const [],
    this.canNavigate = false,
  });

  SplashState copyWith({
    SplashStatus? status,
    List<SystemCheckResult>? checkResults,
    bool? canNavigate,
  }) {
    return SplashState(
      status: status ?? this.status,
      checkResults: checkResults ?? this.checkResults,
      canNavigate: canNavigate ?? this.canNavigate,
    );
  }

  @override
  List<Object> get props => [status, checkResults, canNavigate];
}
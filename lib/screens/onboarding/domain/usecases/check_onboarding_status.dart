import '../repositories/onboarding_repository.dart';

class CheckOnboardingStatus {
  final OnboardingRepository repository;

  const CheckOnboardingStatus(this.repository);

  Future<bool> call() => repository.isOnboardingCompleted();
}

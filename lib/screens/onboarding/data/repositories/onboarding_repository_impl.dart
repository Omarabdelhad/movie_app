import '../../domain/repositories/onboarding_repository.dart';
import '../datasources/onboarding_local_datasource.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingLocalDatasource datasource;

  const OnboardingRepositoryImpl(this.datasource);

  @override
  Future<bool> isOnboardingCompleted() => datasource.isOnboardingCompleted();

  @override
  Future<void> completeOnboarding() => datasource.completeOnboarding();
}

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:movie_app/core/app_assets.dart';
import '../../data/datasources/onboarding_local_datasource.dart';
import '../../data/repositories/onboarding_repository_impl.dart';
import '../../domain/entities/onboarding_item.dart';
import '../../domain/usecases/check_onboarding_status.dart';
import '../../domain/usecases/complete_onboarding.dart';

class OnboardingViewModel extends ChangeNotifier {
  final CompleteOnboarding _completeOnboarding;

  /// Builds the full Clean Architecture dependency graph from an already-
  /// initialized [SharedPreferences] instance (provided by main.dart),
  /// so we never load SharedPreferences twice.
  factory OnboardingViewModel.fromPrefs(SharedPreferences prefs) {
    final datasource = OnboardingLocalDatasource(prefs);
    final repository = OnboardingRepositoryImpl(datasource);
    return OnboardingViewModel._(
      completeOnboarding: CompleteOnboarding(repository),
      checkOnboardingStatus: CheckOnboardingStatus(repository),
    );
  }

  OnboardingViewModel._({
    required CompleteOnboarding completeOnboarding,
    required CheckOnboardingStatus checkOnboardingStatus,
  }) : _completeOnboarding = completeOnboarding;

  // ── Page data (static — defined once at compile time) ─────────────────────
  static const List<OnboardingItem> pages = [
    OnboardingItem(
      imagePath: AppAssets.onBoarding1,
      title: 'Find Your Next\nFavorite Movie Here',
      description:
          'Get access to a huge library of movies to suit all tastes. You will surely like it.',
      primaryButtonText: 'Explore Now',
      showBackButton: false,
    ),
    OnboardingItem(
      imagePath: AppAssets.onBoarding2,
      title: 'Discover Movies',
      description:
          'Explore a vast collection of movies in all qualities and genres. Find your next favorite film with ease.',
      primaryButtonText: 'Next',
      showBackButton: false,
    ),
    OnboardingItem(
      imagePath: AppAssets.onBoarding3,
      title: 'Explore All Genres',
      description:
          'Discover movies from every genre, in all available qualities. Find something new and exciting to watch every day.',
      primaryButtonText: 'Next',
      showBackButton: true,
    ),
    OnboardingItem(
      imagePath: AppAssets.onBoarding4,
      title: 'Create Watchlists',
      description:
          'Save movies to your watchlist to keep track of what you want to watch next. Enjoy films in various qualities and genres.',
      primaryButtonText: 'Next',
      showBackButton: true,
    ),
    OnboardingItem(
      imagePath: AppAssets.onBoarding5,
      title: 'Rate, Review,\nand Learn',
      description:
          "Share your thoughts on the movies you've watched. Dive deep into film details and help others discover great movies with your reviews.",
      primaryButtonText: 'Next',
      showBackButton: true,
    ),
    OnboardingItem(
      imagePath: AppAssets.onBoarding6,
      title: 'Start Watching Now',
      description: null,
      primaryButtonText: 'Finish',
      showBackButton: true,
    ),
  ];

  // ── State ──────────────────────────────────────────────────────────────────
  final PageController pageController = PageController();
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;
  bool get isFirstPage => _currentIndex == 0;
  bool get isLastPage => _currentIndex == pages.length - 1;

  // ── Navigation ─────────────────────────────────────────────────────────────
  void goToNextPage() {
    if (!isLastPage) {
      _currentIndex++;
      pageController.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
      notifyListeners();
    }
  }

  void goToPreviousPage() {
    if (!isFirstPage) {
      _currentIndex--;
      pageController.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
      notifyListeners();
    }
  }

  Future<void> finish(BuildContext context) async {
    await _completeOnboarding();
    if (context.mounted) {
      Navigator.of(context).pushReplacementNamed('/home');
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}

import 'package:shared_preferences/shared_preferences.dart';

class OnboardingLocalDatasource {
  static const String _key = 'has_seen_onboarding';

  final SharedPreferences _prefs;

  const OnboardingLocalDatasource(this._prefs);

  Future<bool> isOnboardingCompleted() async {
    return _prefs.getBool(_key) ?? false;
  }

  Future<void> completeOnboarding() async {
    await _prefs.setBool(_key, true);
  }
}

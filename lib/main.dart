import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:movie_app/core/app_routes.dart';
import 'package:movie_app/core/app_theme.dart';
import 'package:movie_app/screens/home/home_screen.dart';
import 'package:movie_app/screens/home/movie_details/movie_details.dart';
import 'package:movie_app/screens/home/tabs/profile_tab/widgets/update_profile.dart/update_profile_screen.dart';
import 'package:movie_app/screens/onboarding/presentation/pages/onboarding_screen.dart';

void main() async {
  // 1. Initialize binding AND preserve the native splash before any async work.
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // 2. Run all async startup work while the splash is still visible.
  final prefs = await SharedPreferences.getInstance();
  final hasSeenOnboarding = prefs.getBool('has_seen_onboarding') ?? false;
  final initialRoute =
      hasSeenOnboarding ? AppRoutes.home : AppRoutes.onBoarding;

  // 3. Remove the splash — Flutter will now draw the first real frame.
  FlutterNativeSplash.remove();

  runApp(MyApp(initialRoute: initialRoute, prefs: prefs));
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  final SharedPreferences prefs;

  const MyApp({
    super.key,
    required this.initialRoute,
    required this.prefs,
  });

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(519, 926),
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          initialRoute: initialRoute,
          routes: {
            AppRoutes.onBoarding: (context) =>
                OnboardingScreen(prefs: prefs),
            AppRoutes.home: (context) => const HomeScreen(),
            AppRoutes.updateProfile: (context) => const UpdateProfileScreen(),
            AppRoutes.movieDetails: (context) => const MovieDetails(),
          },
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:movie_app/core/app_colors.dart';
import '../../domain/entities/onboarding_item.dart';
import '../viewmodel/onboarding_viewmodel.dart';
import '../widgets/onboarding_action_buttons.dart';
import '../widgets/onboarding_page_item.dart';

class OnboardingScreen extends StatefulWidget {
  /// Already-initialized [SharedPreferences] from main() — no double-load.
  final SharedPreferences prefs;

  const OnboardingScreen({super.key, required this.prefs});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final OnboardingViewModel _vm;

  @override
  void initState() {
    super.initState();
    // Synchronous construction — prefs are already in memory.
    _vm = OnboardingViewModel.fromPrefs(widget.prefs);
  }

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: ListenableBuilder(
        listenable: _vm,
        builder: (context, _) {
          return PageView.builder(
            controller: _vm.pageController,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: OnboardingViewModel.pages.length,
            itemBuilder: (context, index) {
              final item = OnboardingViewModel.pages[index];
              return index == 0
                  ? _buildPageOne(item)
                  : _buildBottomCardPage(item);
            },
          );
        },
      ),
    );
  }

  // ─── Page 1: Full-bleed image with deep bottom gradient ───────────────────
  Widget _buildPageOne(OnboardingItem item) {
    return Stack(
      children: [
        const Positioned.fill(
          child: OnboardingPageItem(
            imagePath: 'assets/images/onBoarding1.png',
            useBottomGradient: true,
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Padding(
            padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 56.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.whiteColor,
                    height: 1.3,
                  ),
                ),
                SizedBox(height: 12.h),
                if (item.description != null)
                  Text(
                    item.description!,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.whiteColor.withOpacity(0.78),
                      height: 1.6,
                    ),
                  ),
                SizedBox(height: 28.h),
                OnboardingPrimaryButton(
                  text: item.primaryButtonText,
                  onPressed: _vm.goToNextPage,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ─── Pages 2–6: Image + dark rounded-top bottom card ──────────────────────
  Widget _buildBottomCardPage(OnboardingItem item) {
    return Stack(
      children: [
        Positioned.fill(
          child: OnboardingPageItem(imagePath: item.imagePath),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: OnboardingBottomCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.whiteColor,
                    height: 1.3,
                  ),
                ),
                SizedBox(height: 10.h),
                if (item.description != null) ...[
                  Text(
                    item.description!,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.whiteColor.withOpacity(0.65),
                      height: 1.6,
                    ),
                  ),
                  SizedBox(height: 24.h),
                ] else
                  SizedBox(height: 20.h),
                OnboardingPrimaryButton(
                  text: item.primaryButtonText,
                  onPressed:
                      _vm.isLastPage ? () => _vm.finish(context) : _vm.goToNextPage,
                ),
                if (item.showBackButton) ...[
                  SizedBox(height: 12.h),
                  OnboardingSecondaryButton(onPressed: _vm.goToPreviousPage),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

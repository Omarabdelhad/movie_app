import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/app_colors.dart';

/// A single full-screen background image with an optional gradient overlay
/// at the bottom (used on page 1 for the full-bleed "movie grid" style).
class OnboardingPageItem extends StatelessWidget {
  final String imagePath;
  final bool useBottomGradient;

  const OnboardingPageItem({
    super.key,
    required this.imagePath,
    this.useBottomGradient = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Background image — fills the full screen
        Image.asset(
          imagePath,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),

        // Gradient overlay — always applied but intensity differs per style
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: useBottomGradient
                    ? const [0.0, 0.45, 1.0]
                    : const [0.0, 0.3, 1.0],
                colors: useBottomGradient
                    ? [
                        Colors.transparent,
                        AppColors.blackColor.withOpacity(0.55),
                        AppColors.blackColor,
                      ]
                    : [
                        Colors.transparent,
                        Colors.transparent,
                        AppColors.blackColor.withOpacity(0.15),
                      ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// The dark rounded-top card container used on pages 2–6.
class OnboardingBottomCard extends StatelessWidget {
  final Widget child;

  const OnboardingBottomCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.blackColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28.r),
          topRight: Radius.circular(28.r),
        ),
      ),
      padding: EdgeInsets.fromLTRB(24.w, 28.h, 24.w, 36.h),
      child: child,
    );
  }
}

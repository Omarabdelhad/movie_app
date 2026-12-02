class OnboardingItem {
  final String imagePath;
  final String title;
  final String? description;
  final String primaryButtonText;
  final bool showBackButton;

  const OnboardingItem({
    required this.imagePath,
    required this.title,
    this.description,
    required this.primaryButtonText,
    this.showBackButton = false,
  });
}

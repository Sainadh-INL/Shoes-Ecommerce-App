class OnboardingData {
  final String image;
  final String? zoomImage;
  final String title;
  final String subtitle;

  OnboardingData({
    required this.image,
    this.zoomImage,
    required this.title,
    required this.subtitle,
  });
}

final List<OnboardingData> onboardingPages = [
  OnboardingData(
    image: 'assets/images/onboarding_images/shoe_1.png',
    title: 'Start Journey \nWith Nike',
    subtitle: 'Smart, Gorgeous & Fashionable \nCollection',
  ),
  OnboardingData(
    image: 'assets/images/onboarding_images/shoe_2.png',
    zoomImage: 'assets/images/onboarding_images/zoom_image.png',
    title: 'Follow Latest\nStyle Shoes',
    subtitle: 'There Are Many Beautiful And Attractive Plants To Your Room',
  ),
  OnboardingData(
    image: 'assets/images/onboarding_images/shoe_3.png',
    title: 'Summer Shoes\nNike 2022',
    subtitle: 'Amet Minim Lit Nodeseru Saku Nandu sit Alique Dolor',
  ),
];
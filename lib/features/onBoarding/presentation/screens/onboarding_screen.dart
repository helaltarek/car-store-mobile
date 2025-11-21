import 'package:car_store_flutter/features/auth/presentation/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../utils/constants.dart';
import '../../../../routes/routes.dart';
import '../../../../widgets/custom_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingItem> _onboardingItems = [
    const OnboardingItem(
      title: 'Buy Parts & Accessories',
      subtitle:
          'Find genuine automotive parts and premium accessories for your vehicle',
      icon: Icons.shopping_bag,
      gradient: [AppColors.primaryDark, AppColors.primaryCharcoal],
    ),
    const OnboardingItem(
      title: 'Book Services',
      subtitle: 'Schedule professional automotive services at your convenience',
      icon: Icons.build,
      gradient: [AppColors.accentRed, AppColors.primaryDark],
    ),
    const OnboardingItem(
      title: 'Drive with Confidence',
      subtitle:
          'Get expert advice and maintain your vehicle with trusted professionals',
      icon: Icons.directions_car,
      gradient: [AppColors.accentYellow, AppColors.primaryDark],
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  void _nextPage() {
    if (_currentPage < _onboardingItems.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  void _completeOnboarding() {
    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => LoginScreen(),));
  }



  @override
  Widget build(BuildContext context) {
    final currentGradient = _onboardingItems[_currentPage].gradient;

    return Scaffold(
      body: Stack(
        children: [
          // Background
//           Container(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: _onboardingItems[_currentPage].gradient,
//               ),
//             ),
//           )
// ,
          AnimatedContainer(
          duration: 600.ms, // flutter_animate supports extensions like .ms
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
          gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: currentGradient,
          ),
          ),),
          // Content
          SafeArea(
            child: Column(
              children: [
                // Skip Button
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.all(AppDimensions.spacing16),
                    child: TextButton(
                      onPressed: _completeOnboarding,
                      child: Text(
                        'Skip',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppColors.textLight.withOpacity(0.8),
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    ),
                  ),
                ),

                // Page View
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: _onPageChanged,
                    itemCount: _onboardingItems.length,
                    itemBuilder: (context, index) {
                      return _buildPage(_onboardingItems[index]).animate().blurXY(begin: 50,end: 0,duration: Duration(seconds: 1))
                          .fadeIn() // uses `Animate.defaultDuration`
                          .scale() // inherits duration from fadeIn
                          .move(delay: 200.ms, duration: 500.ms) // runs after the above w/new duration
                          ;
                    },
                  ),
                ),

                // Bottom Section
                Container(
                  padding: const EdgeInsets.all(AppDimensions.spacing24),
                  child: Column(
                    children: [
                      // Page Indicators
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _onboardingItems.length,
                          (index) => _buildIndicator(index),
                        ),
                      ),

                      const SizedBox(height: AppDimensions.spacing32),

                      // Next Button
                      CustomButton(
                        text: _currentPage == _onboardingItems.length - 1
                            ? 'Get Started'
                            : 'Next',
                        onPressed: _nextPage,
                        type: ButtonType.primary,
                        size: ButtonSize.large,
                      ),

                      const SizedBox(height: AppDimensions.spacing16),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(OnboardingItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spacing24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.textLight.withOpacity(0.1),
              border: Border.all(
                color: AppColors.accentYellow.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Icon(
              item.icon,
              size: 80,
              color: AppColors.accentYellow,
            ),
          ),

          const SizedBox(height: AppDimensions.spacing48),

          // Title
          Text(
            item.title,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: AppColors.textLight,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppDimensions.spacing16),

          // Subtitle
          Text(
            item.subtitle,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textLight.withOpacity(0.8),
                  height: 1.5,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildIndicator(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: _currentPage == index ? 24 : 8,
      decoration: BoxDecoration(
        color: _currentPage == index
            ? AppColors.accentYellow
            : AppColors.textLight.withOpacity(0.3),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class OnboardingItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> gradient;

  const OnboardingItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradient,
  });
}

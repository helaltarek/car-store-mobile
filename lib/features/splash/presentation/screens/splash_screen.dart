import 'package:car_store_flutter/features/bottom%20navigation%20bar/presentation/screens/dashboard_screen.dart';
import 'package:car_store_flutter/features/onBoarding/presentation/screens/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../utils/images.dart';
import '../../../auth/presentation/provider/auth_provider.dart';
import '../../../../utils/constants.dart';
import '../../../../utils/strings.dart';
import '../../../../routes/routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));

    _animationController.forward();

    // Navigate after animation and auth check
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Wait for animation to complete
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // Check authentication status
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    await authProvider.checkAuthStatus();

    // Navigate based on auth status
    if (authProvider.isLoggedIn) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const DashboardScreen()));
    } else {
      // Navigator.of(context).pushReplacementNamed(Routes.onboarding);
      Navigator.of(context).pushReplacement (MaterialPageRoute(builder: (context) => const OnboardingScreen()));

    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primaryDark,
              AppColors.primaryCharcoal,
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animated Logo
              AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return FadeTransition(
                    opacity: _fadeAnimation,
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.textLight.withOpacity(0.1),
                          border: Border.all(
                            color: AppColors.accentYellow.withOpacity(0.5),
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.accentYellow.withOpacity(0.3),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Image.asset(Images.logoNoBackGround),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: AppDimensions.spacing24),

              // App Name
              FadeTransition(
                opacity: _fadeAnimation,
                child: Text(
                  AppStrings.appName(context),
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: AppColors.textLight,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2,
                      ),
                ),
              ),

              const SizedBox(height: AppDimensions.spacing8),

              // Tagline
              FadeTransition(
                opacity: _fadeAnimation,
                child: Text(
                  AppStrings.tagline(context),
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textLight.withOpacity(0.8),
                        fontWeight: FontWeight.w400,
                      ),
                ),
              ),

              const SizedBox(height: AppDimensions.spacing48),

              // Loading Indicator
              FadeTransition(
                opacity: _fadeAnimation,
                child: const CircularProgressIndicator(
                  valueColor:
                      AlwaysStoppedAnimation<Color>(AppColors.accentYellow),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
//  // Not needed with traditional routing
import '../../viewmodels/splash_viewmodel.dart';
import '../../core/themes/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../widgets/main_navigation_wrapper.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/app');
    }
  }

  @override
  Widget build(BuildContext context) {
    final splashState = ref.watch(splashProvider);

    return Scaffold(
      backgroundColor: AppColors.paleCream,
      body: Stack(
        children: [
          // Background decoration
          Positioned.fill(
            child: CustomPaint(
              painter: _CoffeeSplashPainter(),
            ),
          ),

          // Main content
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo and brand
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Coffee cup icon with animation
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                AppColors.primaryBrown.withValues(alpha: 0.2),
                                AppColors.primaryBrown.withValues(alpha: 0.4),
                              ],
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryBrown.withValues(alpha: 0.3),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.coffee,
                            size: 60,
                            color: AppColors.primaryBrown,
                          ),
                        )
                        .animate(
                          onPlay: (controller) => controller.repeat(reverse: true),
                        )
                        .scale(
                          duration: const Duration(seconds: 2),
                          curve: Curves.easeInOut,
                          begin: const Offset(1.0, 1.0),
                          end: const Offset(1.1, 1.1),
                        ),

                        const SizedBox(height: AppConstants.spacingXL),

                        // App name
                        Text(
                          AppConstants.appName,
                          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            color: AppColors.primaryBrown,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          ),
                        )
                        .animate()
                        .fadeIn(duration: 800.ms)
                        .slideY(begin: 0.3, end: 0.0, duration: 800.ms),

                        const SizedBox(height: AppConstants.spacingS),

                        // Tagline
                        Text(
                          'Brewing perfection daily',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.lightBrown,
                            fontStyle: FontStyle.italic,
                          ),
                        )
                        .animate()
                        .fadeIn(duration: 800.ms, delay: 400.ms)
                        .slideY(begin: 0.3, end: 0.0, duration: 800.ms, delay: 400.ms),

                        const SizedBox(height: AppConstants.spacingXXXL),
                      ],
                    ),
                  ),
                ),

                // Progress indicator and loading text
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingXL),
                  child: Column(
                    children: [
                      // Progress bar
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: splashState.progress,
                          backgroundColor: AppColors.secondaryBeige.withValues(alpha: 0.3),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.primaryBrown,
                          ),
                          minHeight: 6,
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 600.ms, delay: 800.ms),

                      const SizedBox(height: AppConstants.spacingM),

                      // Loading text
                      Text(
                        splashState.isCompleted ? 'Ready to brew!' : 'Preparing your coffee...',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.lightBrown,
                        ),
                        textAlign: TextAlign.center,
                      )
                      .animate()
                      .fadeIn(duration: 600.ms, delay: 1000.ms),
                    ],
                  ),
                ),

                const SizedBox(height: AppConstants.spacingXXXL),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CoffeeSplashPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = AppColors.accentCream.withValues(alpha: 0.1);

    // Draw some coffee bean shapes as decoration
    final beanPath1 = Path()
      ..moveTo(size.width * 0.1, size.height * 0.2)
      ..cubicTo(
        size.width * 0.15, size.height * 0.15,
        size.width * 0.25, size.height * 0.15,
        size.width * 0.3, size.height * 0.2,
      )
      ..cubicTo(
        size.width * 0.25, size.height * 0.25,
        size.width * 0.15, size.height * 0.25,
        size.width * 0.1, size.height * 0.2,
      );

    final beanPath2 = Path()
      ..moveTo(size.width * 0.7, size.height * 0.8)
      ..cubicTo(
        size.width * 0.75, size.height * 0.75,
        size.width * 0.85, size.height * 0.75,
        size.width * 0.9, size.height * 0.8,
      )
      ..cubicTo(
        size.width * 0.85, size.height * 0.85,
        size.width * 0.75, size.height * 0.85,
        size.width * 0.7, size.height * 0.8,
      );

    canvas.drawPath(beanPath1, paint);
    canvas.drawPath(beanPath2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
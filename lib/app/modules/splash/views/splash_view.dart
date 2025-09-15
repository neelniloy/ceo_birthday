import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/splash_controller.dart';
import 'dart:math' as math;

class SplashView extends GetView<SplashController> {
  const SplashView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      // Fix status bar appearance
      appBar: PreferredSize(
        preferredSize: Size.zero,
        child: AppBar(
          backgroundColor: const Color(0xFFF8F9FA),
          elevation: 0,
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: Color(0xFFF8F9FA),
            statusBarIconBrightness: Brightness.dark,
            statusBarBrightness: Brightness.light,
          ),
        ),
      ),
      body: Stack(
        children: [
          // Cleaner animated background
          _buildCleanBackground(),

          // Main content
          Center(
            child: Column(
              children: [
                const Spacer(flex: 3),

                // Profile section with better contrast
                _buildEnhancedProfileSection(),

                const Spacer(flex: 2),

                // Loading section with better visibility
                _buildEnhancedLoadingSection(),

                const Spacer(flex: 1),

                // New epic button design
                _buildEpicButton(),

                const SizedBox(height: 60),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCleanBackground() {
    return AnimatedBuilder(
      animation: controller.imageAnimationController,
      builder: (context, child) {
        return CustomPaint(
          size: Size(Get.width, Get.height),
          painter: CleanBackgroundPainter(
            animationProgress: controller.imageAnimationController.value,
          ),
        );
      },
    );
  }

  Widget _buildEnhancedProfileSection() {
    return _DelayedAnimation(
      delay: 0,
      child: Column(
        children: [
          // Enhanced profile image with better visibility
          AnimatedBuilder(
            animation: controller.imageAnimationController,
            builder: (context, child) {
              final breathingScale = 1.0 + math.sin(controller.imageAnimationController.value * 2 * math.pi) * 0.02;
              final glowIntensity = (math.sin(controller.imageAnimationController.value * 3 * math.pi) + 1) / 2;

              return Transform.scale(
                scale: breathingScale,
                child: Container(
                  width: 190,
                  height: 190,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFF667EEA).withOpacity(0.3),
                        const Color(0xFF764BA2).withOpacity(0.1),
                        Colors.transparent,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF667EEA).withOpacity(0.2 + glowIntensity * 0.1),
                        blurRadius: 40 + glowIntensity * 15,
                        spreadRadius: 8 + glowIntensity * 5,
                      ),
                    ],
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(
                        color: const Color(0xFF667EEA).withOpacity(0.2),
                        width: 3,
                      ),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          'assets/images/zabin_photo.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                                ),
                              ),
                              child: const Center(
                                child: Text(
                                  'ZT',
                                  style: TextStyle(
                                    fontSize: 50,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 50),

          // Enhanced text with better contrast
          _DelayedAnimation(
            delay: 600,
            child: Column(
              children: [
                Text(
                  'Happy Birthday',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF2D3436).withOpacity(0.9),
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 18),

                const Text(
                  'Zabin Tasnim',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2D3436),
                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 25),

                // Enhanced decorative elements
                _DelayedAnimation(
                  delay: 200,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 30,
                        height: 1,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              const Color(0xFF667EEA).withOpacity(0.8),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 15),
                        child: Text(
                          '✨',
                          style: TextStyle(
                            fontSize: 20,
                            color: const Color(0xFF667EEA).withOpacity(0.8),
                          ),
                        ),
                      ),
                      Container(
                        width: 30,
                        height: 1,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              const Color(0xFF667EEA).withOpacity(0.8),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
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

  Widget _buildEnhancedLoadingSection() {
    return _DelayedAnimation(
      delay: 1000,
      child: Container(
        width: Get.width * 0.75,
        child: Column(
          children: [
            // Loading text with better contrast
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Container(
                key: ValueKey(controller.loadingStatus.value),
                height: 30,
                child: Obx(() => Text(
                  controller.loadingStatus.value,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFF636E72),
                    fontWeight: FontWeight.w500,
                  ),
                )),
              ),
            ),

            const SizedBox(height: 30),

            // Enhanced progress bar with better visibility
            Container(
              height: 6,
              decoration: BoxDecoration(
                color: const Color(0xFFE9ECEF),
                borderRadius: BorderRadius.circular(3),
              ),
              child: Obx(() => Stack(
                children: [
                  // Progress fill
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutCubic,
                    width: (Get.width * 0.75) * (controller.loadingProgress.value / 100),
                    height: 6,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF667EEA),
                          Color(0xFF764BA2),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),

                  // Enhanced shine effect
                  AnimatedBuilder(
                    animation: controller.confettiAnimationController,
                    builder: (context, child) {
                      final progress = controller.loadingProgress.value / 100;
                      final shinePosition = (Get.width * 0.75) * progress;

                      return Positioned(
                        left: shinePosition - 40,
                        child: Container(
                          width: 80,
                          height: 6,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                Colors.white.withOpacity(0.8),
                                Colors.transparent,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              )),
            ),

            const SizedBox(height: 18),

            // Enhanced progress percentage
            Obx(() => TweenAnimationBuilder<double>(
              key: ValueKey(controller.loadingProgress.value),
              tween: Tween(begin: 0.0, end: controller.loadingProgress.value.toDouble()),
              duration: const Duration(milliseconds: 300),
              builder: (context, value, child) {
                return Text(
                  '${value.round()}%',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF636E72),
                    fontWeight: FontWeight.w600,
                  ),
                );
              },
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildEpicButton() {
    return Obx(() => controller.showCelebrationButton.value
        ? _DelayedAnimation(
      delay: 0,
      child: AnimatedBuilder(
        animation: controller.pulseAnimationController,
        builder: (context, child) {
          final pulseScale = 1.0 + (controller.pulseAnimation.value - 1.0) * 0.05;
          final glowIntensity = (math.sin(controller.pulseAnimationController.value * 2 * math.pi) + 1) / 2;

          return Transform.scale(
            scale: pulseScale,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF667EEA).withOpacity(0.3 + glowIntensity * 0.2),
                    blurRadius: 25 + glowIntensity * 10,
                    spreadRadius: 3 + glowIntensity * 2,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    controller.navigateToWebView();
                  },
                  borderRadius: BorderRadius.circular(25),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 35,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF667EEA),
                          Color(0xFF764BA2),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Animated gift icon
                        AnimatedBuilder(
                          animation: controller.imageAnimationController,
                          builder: (context, child) {
                            return Transform.rotate(
                              angle: math.sin(controller.imageAnimationController.value * 4 * math.pi) * 0.1,
                              child: const Icon(
                                Icons.card_giftcard_rounded,
                                size: 22,
                                color: Colors.white,
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: 12),

                        const Text(
                          'Open Your Surprise',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(width: 12),

                        // Animated sparkle
                        AnimatedBuilder(
                          animation: controller.pulseAnimationController,
                          builder: (context, child) {
                            return Transform.scale(
                              scale: 0.8 + (pulseScale - 1.0) * 2,
                              child: const Text(
                                '✨',
                                style: TextStyle(
                                  fontSize: 16,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    )
        : const SizedBox.shrink());
  }
}

// Updated custom delayed animation widget
class _DelayedAnimation extends StatefulWidget {
  final Widget child;
  final int delay;

  const _DelayedAnimation({required this.child, required this.delay});

  @override
  _DelayedAnimationState createState() => _DelayedAnimationState();
}

class _DelayedAnimationState extends State<_DelayedAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: widget.child,
      ),
    );
  }
}

// Clean background painter with better visibility
class CleanBackgroundPainter extends CustomPainter {
  final double animationProgress;

  CleanBackgroundPainter({required this.animationProgress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Subtle floating circles with better contrast
    for (int i = 0; i < 3; i++) {
      final radius = 120.0 + i * 60.0;
      final x = size.width / 2 + math.cos(animationProgress * 2 * math.pi / 4 + i * 2) * 80;
      final y = size.height / 2 + math.sin(animationProgress * 2 * math.pi / 5 + i * 1.5) * 60;

      paint.shader = RadialGradient(
        colors: [
          const Color(0xFF667EEA).withOpacity(0.08 - i * 0.02),
          const Color(0xFF764BA2).withOpacity(0.04 - i * 0.01),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: Offset(x, y), radius: radius));

      canvas.drawCircle(Offset(x, y), radius, paint);
    }

    // Subtle grid pattern
    final gridPaint = Paint()
      ..color = const Color(0xFF667EEA).withOpacity(0.03)
      ..strokeWidth = 0.5;

    for (int i = 0; i < 6; i++) {
      final offset = animationProgress * 40;
      final x = (i * size.width / 6 + offset) % size.width;
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        gridPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              const Spacer(flex: 2),

              // Person's photo with clean white border
              Container(
                    width: 160,
                    height: 160,
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x1A000000),
                          blurRadius: 20,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/zabin_photo.jpg',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey.shade200,
                            child: const Icon(
                              Icons.person,
                              size: 60,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),
                  )
                  .animate()
                  .fadeIn(
                    delay: const Duration(milliseconds: 400),
                    duration: const Duration(milliseconds: 1000),
                  )
                  .scale(
                    begin: const Offset(0.8, 0.8),
                    duration: const Duration(milliseconds: 1000),
                    curve: Curves.easeOut,
                  ),

              const SizedBox(height: 50),

              // Clean "Happy Birthday" text
              const Text(
                'Happy Birthday',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF666666),
                  letterSpacing: 1,
                ),
              ).animate().fadeIn(
                delay: const Duration(milliseconds: 1000),
                duration: const Duration(milliseconds: 800),
              ),

              const SizedBox(height: 25),

              // Name with simple typewriter animation
              Container(
                height: 60,
                child: AnimatedTextKit(
                  animatedTexts: [
                    TypewriterAnimatedText(
                      'Zabin Tasnim',
                      textStyle: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF333333),
                      ),
                      speed: const Duration(milliseconds: 100),
                    ),
                  ],
                  isRepeatingAnimation: false,
                ),
              ),

              const SizedBox(height: 30),

              // Star divider
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 40, height: 1, color: Colors.grey.shade300),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Text('✨', style: TextStyle(fontSize: 20)),
                  ),
                  Container(width: 40, height: 1, color: Colors.grey.shade300),
                ],
              ).animate().fadeIn(
                delay: const Duration(milliseconds: 2000),
                duration: const Duration(milliseconds: 600),
              ),

              const Spacer(flex: 2),

              // Subtitle message
              Obx(
                () => Text(
                  controller.showButton.value
                      ? 'Birthday surprise is ready! 🎁'
                      : 'Birthday surprise is loading... ⏰',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w400,
                  ),
                ).animate().fadeIn(
                  delay: const Duration(milliseconds: 500),
                  duration: const Duration(milliseconds: 600),
                ),
              ),

              const SizedBox(height: 40),

              // Progress bar
              Container(
                width: double.infinity,
                height: 6,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(3),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: 1.0,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                      ),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ).animate().scaleX(
                begin: 0.0,
                duration: const Duration(milliseconds: 5000),
                curve: Curves.easeInOut,
              ),
              Obx(
                () =>
                    controller.showButton.value
                        ? Column(
                          children: [
                            const SizedBox(height: 8),
                            // Progress text
                            const Text(
                              '100%',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF666666),
                                fontWeight: FontWeight.w500,
                              ),
                            ).animate().fadeIn(
                              delay: const Duration(milliseconds: 800),
                            ),

                            const SizedBox(height: 40),

                            // Clean button
                            // Clean button with subtle text animation
                            Obx(
                              () =>
                                  controller.showButton.value
                                      ? Container(
                                            width: double.infinity,
                                            height: 56,
                                            decoration: BoxDecoration(
                                              gradient: const LinearGradient(
                                                colors: [
                                                  Color(0xFF6366F1),
                                                  Color(0xFF8B5CF6),
                                                ],
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(28),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: const Color(
                                                    0xFF6366F1,
                                                  ).withOpacity(0.3),
                                                  blurRadius: 20,
                                                  offset: const Offset(0, 10),
                                                ),
                                              ],
                                            ),
                                            child: ElevatedButton.icon(
                                              onPressed: () {
                                                HapticFeedback.lightImpact();
                                                controller.navigateToWebView();
                                              },
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    Colors.transparent,
                                                shadowColor: Colors.transparent,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(28),
                                                ),
                                              ),
                                              icon: const Icon(
                                                    Icons.card_giftcard,
                                                    color: Colors.white,
                                                    size: 20,
                                                  )
                                                  .animate()
                                                  .fadeIn(
                                                    delay: const Duration(
                                                      milliseconds: 200,
                                                    ),
                                                  )
                                                  .scale(
                                                    begin: const Offset(
                                                      0.8,
                                                      0.8,
                                                    ),
                                                  ),

                                              label: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text(
                                                        'Open Your Surprise',
                                                        style: const TextStyle(
                                                          fontSize: 18,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: Colors.white,
                                                        ),
                                                      )
                                                      .animate()
                                                      .fadeIn(
                                                        delay: const Duration(
                                                          milliseconds: 400,
                                                        ),
                                                        duration:
                                                            const Duration(
                                                              milliseconds: 800,
                                                            ),
                                                      )
                                                      .slideX(
                                                        begin: -0.2,
                                                        duration:
                                                            const Duration(
                                                              milliseconds: 800,
                                                            ),
                                                        curve: Curves.easeOut,
                                                      ),

                                                  const SizedBox(width: 8),

                                                  const Text(
                                                        '✨',
                                                        style: TextStyle(
                                                          fontSize: 16,
                                                        ),
                                                      )
                                                      .animate()
                                                      .fadeIn(
                                                        delay: const Duration(
                                                          milliseconds: 800,
                                                        ),
                                                      )
                                                      .scale(
                                                        begin: const Offset(
                                                          0.5,
                                                          0.5,
                                                        ),
                                                        curve:
                                                            Curves.elasticOut,
                                                      ),
                                                ],
                                              ),
                                            ),
                                          )
                                          .animate()
                                          .fadeIn(
                                            duration: const Duration(
                                              milliseconds: 600,
                                            ),
                                          )
                                          .slideY(
                                            begin: 0.2,
                                            duration: const Duration(
                                              milliseconds: 600,
                                            ),
                                            curve: Curves.easeOut,
                                          )
                                      : const SizedBox.shrink(),
                            ),
                          ],
                        )
                        : const SizedBox.shrink(),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

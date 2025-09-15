import 'dart:ui';
import 'dart:math' as math;
import 'package:flutter/animation.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../core/constants.dart';
import '../../../routes/app_pages.dart';

class SplashController extends GetxController with GetTickerProviderStateMixin {
  final RxInt loadingProgress = 0.obs;
  final RxString loadingStatus = 'Initializing...'.obs;
  final RxBool isWebViewReady = false.obs;
  final RxBool showCelebrationButton = false.obs;

  late WebViewController preloadController;

  // Animation controllers
  late AnimationController imageAnimationController;
  late AnimationController textAnimationController;
  late AnimationController confettiAnimationController;
  late AnimationController pulseAnimationController;

  // Animations
  late Animation<double> imageScaleAnimation;
  late Animation<double> imageRotationAnimation;
  late Animation<Offset> imageSlideAnimation;
  late Animation<double> textFadeAnimation;
  late Animation<double> confettiAnimation;
  late Animation<double> pulseAnimation;

  @override
  void onInit() {
    super.onInit();
    _initializeAnimations();
    _startAnimationSequence();
    _initializeWebView();
  }

  void _initializeAnimations() {
    // Ultra-smooth, longer duration animations
    imageAnimationController = AnimationController(
      duration: const Duration(seconds: 12),
      vsync: this,
    );

    textAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    confettiAnimationController = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    );

    pulseAnimationController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );

    // Smooth cubic curves
    imageScaleAnimation = Tween<double>(
      begin: 0.85,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: imageAnimationController,
      curve: Curves.easeOutCubic,
    ));

    textFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: textAnimationController,
      curve: Curves.easeOutCubic,
    ));

    // Very subtle pulse
    pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.02,
    ).animate(CurvedAnimation(
      parent: pulseAnimationController,
      curve: Curves.easeInOut,
    ));

    confettiAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: confettiAnimationController,
      curve: Curves.linear,
    ));
  }

  void _startAnimationSequence() {
    // Start smooth background animations
    imageAnimationController.repeat();
    confettiAnimationController.repeat();

    // Delayed text animation for better sequencing
    Future.delayed(const Duration(milliseconds: 1200), () {
      textAnimationController.forward();
    });
  }

  void _showCelebrationButton() {
    showCelebrationButton.value = true;
    // Very gentle pulsing
    pulseAnimationController.repeat(reverse: true);
  }

  void _initializeWebView() {
    loadingStatus.value = 'Setting up the birthday surprise...';

    preloadController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            loadingProgress.value = progress;
            if (progress < 30) {
              loadingStatus.value = 'Preparing the celebration...';
            } else if (progress < 70) {
              loadingStatus.value = 'Adding birthday magic...';
            } else if (progress < 100) {
              loadingStatus.value = 'Almost ready for the surprise...';
            }
          },
          onPageStarted: (String url) {
            loadingStatus.value = 'Loading birthday wishes...';
          },
          onPageFinished: (String url) {
            loadingStatus.value = 'Birthday surprise is ready! 🎉';
            isWebViewReady.value = true;
            _showCelebrationButton();
          },
          onWebResourceError: (WebResourceError error) {
            loadingStatus.value = 'Oops! Retrying the surprise...';
            _retryConnection();
          },
        ),
      );

    // Start loading the fixed URL
    _loadFixedUrl();
  }

  void _loadFixedUrl() {
    loadingStatus.value = 'Loading birthday website...';
    preloadController.loadRequest(Uri.parse(AppConstants.FIXED_URL));
  }

  void _retryConnection() {
    Future.delayed(const Duration(seconds: 2), () {
      if (!isWebViewReady.value) {
        _loadFixedUrl();
      }
    });
  }

  void navigateToWebView() {
    // Stop all animations
    pulseAnimationController.stop();

    // Pass the preloaded WebViewController to the WebView page
    Get.offNamed(
      Routes.WEBVIEW,
      arguments: {
        'preloadedController': preloadController,
        'url': AppConstants.FIXED_URL,
      },
    );
  }

  String _getHostFromUrl(String url) {
    try {
      return Uri.parse(url).host;
    } catch (e) {
      return 'website';
    }
  }

  @override
  void onClose() {
    imageAnimationController.dispose();
    textAnimationController.dispose();
    confettiAnimationController.dispose();
    pulseAnimationController.dispose();
    super.onClose();
  }
}
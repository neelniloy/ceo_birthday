import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../controllers/app_webview_controller.dart';
import 'dart:math' as math;

class WebViewPage extends GetView<AppWebViewController> {
  const WebViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return await _onWillPop();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: _buildEnhancedAppBar(),
        body: _buildEnhancedBody(),
        floatingActionButton: _buildFloatingReloadButton(),
      ),
    );
  }

  Future<bool> _onWillPop() async {
    // Add haptic feedback
    HapticFeedback.lightImpact();

    // Check if WebView can go back
    if (await controller.webViewController.canGoBack()) {
      controller.goBack();
      return false; // Don't exit the app
    } else {
      // Show birthday-themed exit confirmation
      return await _showEnhancedBirthdayExitDialog();
    }
  }

  Future<bool> _showEnhancedBirthdayExitDialog() async {
    return await Get.dialog<bool>(
      AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        elevation: 20,
        title: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                  ),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text(
                    '🎂',
                    style: TextStyle(fontSize: 35),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'Leaving so soon?',
                style: TextStyle(
                  color: Color(0xFF2D3436),
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
            ],
          ),
        ),
        content: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF667EEA).withOpacity(0.1),
                      const Color(0xFF764BA2).withOpacity(0.05),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  children: [
                    Text(
                      'The birthday celebration is still going on! 🎉',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF2D3436),
                        fontWeight: FontWeight.w500,
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Are you sure you want to leave this special moment?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF636E72),
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          Container(
            width: double.infinity,
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => Get.back(result: false),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF667EEA),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 3,
                    ),
                    icon: const Text('🎈', style: TextStyle(fontSize: 18)),
                    label: const Text(
                      'Continue Celebrating!',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () => Get.back(result: true),
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF636E72),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'End Party',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      barrierDismissible: false,
    ) ?? false;
  }

  PreferredSizeWidget _buildEnhancedAppBar() {
    return AppBar(
      title: Text(
        'Happy Birthday Zabin Tasnim! 🎂',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 17,
        ),
      ),
      backgroundColor: const Color(0xFF667EEA),
      foregroundColor: Colors.white,
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      actions: [
        Obx(() => IconButton(
          icon: Icon(
            controller.isLoading.value ? Icons.close : Icons.refresh,
            size: 22,
          ),
          onPressed: () {
            HapticFeedback.lightImpact();
            if (controller.isLoading.value) {
              controller.stop();
            } else {
              controller.reload();
            }
          },
        )),
        IconButton(
          icon: const Icon(Icons.share, size: 22),
          onPressed: () {
            HapticFeedback.lightImpact();
            controller.shareCurrentUrl();
          },
        ),
      ],
    );
  }

  Widget _buildEnhancedBody() {
    return Obx(() {
      if (!controller.hasInternetConnection.value) {
        return _buildNoInternetView();
      }

      // Clean WebView with proper scrolling
      return Container(
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(0),
            topRight: Radius.circular(0),
          ),
          child: WebViewWidget(controller: controller.webViewController),
        ),
      );
    });
  }

  Widget _buildFloatingReloadButton() {
    return Obx(() {
      // Only show during specific states
      bool showStopButton = controller.isLoading.value;
      bool showRefreshButton = !controller.hasInternetConnection.value;

      if (!showStopButton && !showRefreshButton) {
        return const SizedBox.shrink();
      }

      return TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.0, end: 1.0),
        duration: const Duration(milliseconds: 300),
        builder: (context, value, child) {
          return Transform.scale(
            scale: value,
            child: FloatingActionButton(
              onPressed: () {
                HapticFeedback.mediumImpact();
                if (controller.isLoading.value) {
                  // Stop loading
                  controller.isLoading.value = false;
                  controller.loadingProgress.value = 100;
                } else {
                  // Refresh page
                  controller.reload();
                }
              },
              backgroundColor: controller.isLoading.value
                  ? Colors.red.shade400
                  : const Color(0xFF667EEA),
              foregroundColor: Colors.white,
              elevation: 8,
              child: Icon(
                controller.isLoading.value ? Icons.stop : Icons.refresh,
                size: 28,
              ),
            ),
          );
        },
      );
    });
  }

  Widget _buildNoInternetView() {
    return RefreshIndicator(
      onRefresh: () async {
        HapticFeedback.lightImpact();
        controller.reload();
        await Future.delayed(const Duration(milliseconds: 500));
      },
      color: const Color(0xFF667EEA),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Container(
          height: Get.height - kToolbarHeight - 100,
          child: Center(
            child: Container(
              margin: const EdgeInsets.all(30),
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Animated no internet icon
                  TweenAnimationBuilder(
                    tween: Tween<double>(begin: 0, end: 1),
                    duration: const Duration(seconds: 1),
                    builder: (context, value, child) {
                      return Transform.scale(
                        scale: value,
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFF667EEA).withOpacity(0.2),
                                const Color(0xFF764BA2).withOpacity(0.1),
                              ],
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.wifi_off_rounded,
                            size: 50,
                            color: Color(0xFF636E72),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Oops! No Internet',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3436),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    'The birthday celebration needs an internet connection to continue!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color(0xFF636E72),
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    'Pull down to refresh or tap the button below',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: const Color(0xFF636E72).withOpacity(0.8),
                      fontStyle: FontStyle.italic,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Enhanced retry button
                  Container(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        HapticFeedback.mediumImpact();
                        controller.reload();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF667EEA),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 5,
                      ),
                      icon: const Text('🎉', style: TextStyle(fontSize: 20)),
                      label: const Text(
                        'Rejoin the Party!',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Tips section
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: const Color(0xFF667EEA).withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.lightbulb_outline,
                              size: 16,
                              color: const Color(0xFF667EEA),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Quick Tips:',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF667EEA),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          '• Check your WiFi or mobile data\n• Try moving to a better signal area\n• Contact your network provider if issues persist',
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF636E72),
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
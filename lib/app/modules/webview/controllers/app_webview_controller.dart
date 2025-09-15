import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/constants.dart';

class AppWebViewController extends GetxController {
  late WebViewController webViewController;

  final RxString currentUrl = ''.obs;
  final RxString pageTitle = ''.obs;
  final RxBool isLoading = false.obs;
  final RxBool canGoBack = false.obs;
  final RxBool canGoForward = false.obs;
  final RxInt loadingProgress = 100.obs;
  final RxBool hasInternetConnection = true.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeWebView();
    _checkConnectivity();
  }

  void _initializeWebView() {
    // Check if we have a preloaded controller from splash
    final preloadedController = Get.arguments?['preloadedController'];
    final url = Get.arguments?['url'] ?? AppConstants.FIXED_URL;

    if (preloadedController != null) {
      // Use the preloaded controller
      webViewController = preloadedController;
      currentUrl.value = url;
      isLoading.value = false;
      loadingProgress.value = 100;
      _updateNavigationState();
      _updatePageTitle();
    } else {
      // Fallback: create new controller if preloaded one is not available
      _createNewWebViewController(url);
    }
  }

  void _createNewWebViewController(String url) {
    webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            loadingProgress.value = progress;
            isLoading.value = progress < 100;
          },
          onPageStarted: (String url) {
            isLoading.value = true;
            currentUrl.value = url;
          },
          onPageFinished: (String url) {
            isLoading.value = false;
            currentUrl.value = url;
            _updateNavigationState();
            _updatePageTitle();
          },
          onWebResourceError: (WebResourceError error) {
            _showErrorSnackbar('Failed to load page: ${error.description}');
          },
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('mailto:') ||
                request.url.startsWith('tel:') ||
                request.url.startsWith('sms:')) {
              _launchExternalUrl(request.url);
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(url));
  }

  void _checkConnectivity() {
    Connectivity().onConnectivityChanged.listen((ConnectivityResult result) {
      hasInternetConnection.value = result != ConnectivityResult.none;
      if (!hasInternetConnection.value) {
        _showErrorSnackbar('No internet connection');
      }
    });
  }

  void _updateNavigationState() async {
    try {
      canGoBack.value = await webViewController.canGoBack();
      canGoForward.value = await webViewController.canGoForward();
    } catch (e) {
      // Handle potential errors
    }
  }

  void _updatePageTitle() async {
    try {
      final title = await webViewController.getTitle();
      pageTitle.value = title ?? '';
    } catch (e) {
      // Handle potential errors
    }
  }

  void goBack() {
    webViewController.goBack();
  }

  void goForward() {
    webViewController.goForward();
  }

  void reload() {
    webViewController.reload();
  }

  void goHome() {
    webViewController.loadRequest(Uri.parse(AppConstants.FIXED_URL));
  }

  void shareCurrentUrl() {
    Share.share(currentUrl.value);
  }

  void _launchExternalUrl(String url) async {
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      }
    } catch (e) {
      _showErrorSnackbar('Could not launch $url');
    }
  }

  void openInBrowser() {
    _launchExternalUrl(currentUrl.value);
  }

  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.withOpacity(0.8),
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
    );
  }

  void showPageInfo() {
    Get.dialog(
      AlertDialog(
        title: const Text('Page Information'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Title: ${pageTitle.value}'),
            const SizedBox(height: 8),
            Text('URL: ${currentUrl.value}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  // Add this method to your app_webview_controller.dart

  void stop() {
    try {
      // Note: WebView stop functionality might be limited
      // This is a placeholder for stopping loading
      isLoading.value = false;
      loadingProgress.value = 0;
    } catch (e) {
      // Handle any errors
    }
  }

}
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  final RxBool showButton = false.obs;

  @override
  void onInit() {
    super.onInit();
    _startAnimations();
  }

  void _startAnimations() {
    // Show button after all animations complete
    Future.delayed(const Duration(seconds: 5), () {
      showButton.value = true;
    });
  }

  void navigateToWebView() {
    Get.offNamed(Routes.WEBVIEW);
  }
}

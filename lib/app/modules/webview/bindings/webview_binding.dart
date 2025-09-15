import 'package:get/get.dart';
import '../controllers/app_webview_controller.dart';

class WebViewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AppWebViewController>(() => AppWebViewController());
  }
}
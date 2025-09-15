part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const SPLASH = _Paths.SPLASH;
  static const WEBVIEW = _Paths.WEBVIEW;
}

abstract class _Paths {
  _Paths._();
  static const SPLASH = '/splash';
  static const WEBVIEW = '/webview';
}
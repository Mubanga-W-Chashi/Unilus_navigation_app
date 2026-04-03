import 'package:flutter/foundation.dart';

class AppPlatformContext {
  const AppPlatformContext({
    required this.isWeb,
    required this.isAndroid,
    required this.isIos,
    required this.isDesktop,
  });

  factory AppPlatformContext.current() {
    if (kIsWeb) {
      return const AppPlatformContext(
        isWeb: true,
        isAndroid: false,
        isIos: false,
        isDesktop: false,
      );
    }

    return AppPlatformContext(
      isWeb: false,
      isAndroid: defaultTargetPlatform == TargetPlatform.android,
      isIos: defaultTargetPlatform == TargetPlatform.iOS,
      isDesktop:
          defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux ||
          defaultTargetPlatform == TargetPlatform.macOS,
    );
  }

  final bool isWeb;
  final bool isAndroid;
  final bool isIos;
  final bool isDesktop;

  bool get isWebLike => isWeb || isDesktop;
}

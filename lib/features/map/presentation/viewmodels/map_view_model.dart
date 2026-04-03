import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../models/map_foundation_step.dart';

class MapViewModel {
  const MapViewModel({required this.isOffline});

  final bool isOffline;

  bool get isDesktopPreview =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux ||
          defaultTargetPlatform == TargetPlatform.macOS);

  String get appBarTitle => 'Map foundation';

  String get connectionLabel =>
      isOffline ? 'Offline mode is currently active.' : 'Online mode is currently active.';

  IconData get connectionIcon =>
      isOffline ? Icons.cloud_off_rounded : Icons.wifi_rounded;

  Color get connectionAccent =>
      isOffline ? const Color(0xFFC67B53) : const Color(0xFF1F4D3D);

  Color get connectionBackground =>
      isOffline ? const Color(0xFFFFF3E8) : const Color(0xFFEAF5EC);

  Color get connectionBorder =>
      isOffline ? const Color(0xFFF0D0B3) : const Color(0xFFCADFCE);

  String get heroTitle => 'This is where live campus navigation will land.';

  String get heroBody =>
      'The Google Maps integration, campus markers, destination lookup, and '
      'route guidance will grow from this feature instead of being scattered '
      'through the app.';

  String get platformTitle =>
      isDesktopPreview ? 'Windows is in preview mode for maps.' : 'This target is ready for map integration work.';

  String get platformBody =>
      isDesktopPreview
          ? 'We are keeping the map feature safe for desktop development by '
              'building the structure first. The mobile map plugin will be '
              'introduced carefully so Windows stays usable while you build.'
          : 'This is the path where the mobile map experience will eventually '
              'render the real Google Map surface.';

  String get testingBody =>
      'For now, these controls let you verify startup flow and offline/online '
      'behavior without waiting for real map services or live connectivity monitoring.';

  List<MapFoundationStep> get steps => const [
        MapFoundationStep(
          title: 'Map feature structure',
          description:
              'Keep screen, viewmodel, widgets, and future map logic in one focused feature.',
          isCurrent: false,
        ),
        MapFoundationStep(
          title: 'Service contracts',
          description:
              'Prepare clean seams for location, map provider, and campus routing data.',
          isCurrent: false,
        ),
        MapFoundationStep(
          title: 'Google Maps setup',
          description:
              'Add the mobile plugin and native API-key setup once we are ready to integrate it safely.',
          isCurrent: true,
        ),
        MapFoundationStep(
          title: 'Campus data and routing',
          description:
              'Introduce destinations, markers, and route behavior on top of the map surface.',
          isCurrent: false,
        ),
      ];
}

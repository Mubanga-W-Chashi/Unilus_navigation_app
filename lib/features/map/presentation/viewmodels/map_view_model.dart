import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../core/campus/silverest_campus_profile.dart';
import '../models/map_foundation_step.dart';

class MapViewModel {
  const MapViewModel({required this.isOffline});

  final bool isOffline;
  final SilverestCampusProfile campus = SilverestCampusProfile.current;

  bool get isDesktopPreview =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux ||
          defaultTargetPlatform == TargetPlatform.macOS);

  String get appBarTitle => 'Unilus Navigator';

  String get appBarSubtitle => 'Silverest campus';

  String get satelliteAssetPath =>
      'assets/references/silverest_satellite_reference.jpeg';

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
      'Use this screen to search campus places, choose a destination, and '
      'start navigation from a distinctly Unilus home instead of copying '
      'Google Maps wholesale.';

  String get searchHint => 'Search campus places';

  List<String> get quickFilters => const [
        'Admin',
        'Library',
        'Lecture Halls',
        'Cafeteria',
      ];

  List<CampusDestination> get featuredDestinations =>
      campus.destinations.where((destination) => destination.isPopular).toList();

  String get campusTitle => campus.name;

  String get cityLabel => campus.city;

  CampusViewport get viewport => campus.viewport;

  List<CampusDestination> get destinations => campus.destinations;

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
      'Preview controls still exist behind the scenes, but the visible surface '
      'is now closer to the branded product direction.';

  String get offCampusHandoffTitle =>
      'Hand off to full Google Maps only when the trip leaves campus.';

  String get offCampusHandoffBody =>
      'Inside the app, search and route behavior should stay focused on Silverest. '
      'If a person wants somewhere beyond campus, the app can optionally pass that trip to full Google Maps instead of pretending to own every journey.';

  String get liveRouteTitle =>
      'The active phone route should feel like a real navigation mode.';

  String get liveRouteBody =>
      'This current page is still the map foundation. The next screen after this should become a live route surface designed for movement, not just browsing.';

  List<String> get liveRoutePoints => const [
        'A full-screen map with the user location updating as they move.',
        'A clear highlighted path, next-turn instruction, and ETA.',
        'A recenter control and a start or end navigation action.',
        'A route progress panel that stays readable while walking.',
      ];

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
          isCurrent: false,
        ),
        MapFoundationStep(
          title: 'Campus data and routing',
          description:
              'Introduce destinations, markers, and route behavior on top of the map surface.',
          isCurrent: false,
        ),
        MapFoundationStep(
          title: 'Live route mode',
          description:
              'Upgrade from browsing to active, moving navigation for the phone experience.',
          isCurrent: true,
        ),
      ];
}

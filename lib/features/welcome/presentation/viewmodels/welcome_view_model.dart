import 'package:flutter/material.dart';

import '../../../../core/platform/app_platform_context.dart';
import '../models/feature_highlight.dart';
import '../models/journey_stop.dart';
import '../models/platform_access_option.dart';
import '../models/trust_highlight.dart';

class WelcomeViewModel {
  const WelcomeViewModel({required this.platform});

  final AppPlatformContext platform;

  String get badgeText => 'Made to help people feel less lost on campus';

  String get headline =>
      'Find your way around Silverest with calm, clarity, and confidence.';

  String get description =>
      'Unilus Navigator is not just about directions. It is about helping '
      'first years, visitors, and returning students feel guided the moment '
      'they open the app.';

  String get routeHeading => 'Today you are heading to the Library Annex';

  String get primaryActionLabel =>
      platform.isWebLike ? 'Use web app now' : 'Take me somewhere';

  String get secondaryActionLabel =>
      platform.isWebLike ? 'Preview campus map' : 'Explore campus first';

  String get confidenceMessage =>
      platform.isWebLike
          ? 'The browser version is the fast way in, while Android is planned as the flagship live-navigation build.'
          : 'This is the kind of first impression that earns trust before a single route is started.';

  bool get showGetAppPrompt => platform.isWebLike;

  bool get showPlatformAccessCard => platform.isWebLike || platform.isIos;

  String get platformAccessTitle =>
      platform.isWebLike
          ? 'Start on the web, then graduate to the app.'
          : 'iOS is still in production, but the product direction is already set.';

  String get platformAccessBody =>
      platform.isWebLike
          ? 'Android is intended to become the richest experience for live campus navigation. Until then, the web app can carry browsing and campus wayfinding.'
          : 'The iOS build is still in production, so the web experience will serve as the fallback while the native version catches up.';

  List<PlatformAccessOption> get platformAccessOptions => const [
        PlatformAccessOption(
          icon: Icons.android_rounded,
          title: 'Android app',
          body:
              'This will be the flagship experience for live routing, moving-location guidance, and richer navigation controls.',
          isPrimary: true,
        ),
        PlatformAccessOption(
          icon: Icons.phone_iphone_rounded,
          title: 'iOS app',
          body:
              'Still in production. iPhone users should be able to rely on the web app in the meantime.',
          isPrimary: false,
        ),
        PlatformAccessOption(
          icon: Icons.language_rounded,
          title: 'Web app',
          body:
              'Best for immediate access, campus browsing, and lightweight navigation without an install.',
          isPrimary: false,
        ),
      ];

  List<TrustHighlight> get trustHighlights => const [
    TrustHighlight(icon: Icons.route_rounded, label: 'Clear campus routes'),
    TrustHighlight(
      icon: Icons.school_rounded,
      label: 'Friendly for new students',
    ),
    TrustHighlight(
      icon: Icons.place_rounded,
      label: 'Built for real destinations',
    ),
  ];

  List<JourneyStop> get journeyStops => const [
    JourneyStop(
      title: 'Current location',
      subtitle: 'Main gate arrival point',
      isAccent: false,
    ),
    JourneyStop(
      title: 'Next turn',
      subtitle: 'Pass the student centre and keep left',
      isAccent: true,
    ),
    JourneyStop(
      title: 'Arrival',
      subtitle: 'Library Annex in about 4 minutes',
      isAccent: false,
    ),
  ];

  List<FeatureHighlight> get featureHighlights => const [
    FeatureHighlight(
      icon: Icons.waving_hand_rounded,
      title: 'Warm onboarding',
      body:
          'The first seconds should reassure people that the app '
          'understands campus life and is here to help.',
    ),
    FeatureHighlight(
      icon: Icons.animation_rounded,
      title: 'Delight with purpose',
      body:
          'Small transitions, soft motion, and responsive buttons make '
          'the experience feel cared for rather than mechanical.',
    ),
    FeatureHighlight(
      icon: Icons.favorite_border_rounded,
      title: 'Memorable utility',
      body:
          'When navigation feels smooth and human, users trust it, '
          'return to it, and talk about it.',
    ),
  ];
}

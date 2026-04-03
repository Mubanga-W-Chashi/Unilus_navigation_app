import 'package:flutter/material.dart';

import '../models/feature_highlight.dart';
import '../models/journey_stop.dart';
import '../models/trust_highlight.dart';

class WelcomeViewModel {
  const WelcomeViewModel();

  String get badgeText => 'Made to help people feel less lost on campus';

  String get headline =>
      'Find your way around Silverest with calm, clarity, and confidence.';

  String get description =>
      'Unilus Navigator is not just about directions. It is about helping '
      'first years, visitors, and returning students feel guided the moment '
      'they open the app.';

  String get routeHeading => 'Today you are heading to the Library Annex';

  String get primaryActionLabel => 'Take me somewhere';

  String get secondaryActionLabel => 'Explore campus first';

  String get confidenceMessage =>
      'This is the kind of first impression that earns trust before a '
      'single route is started.';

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

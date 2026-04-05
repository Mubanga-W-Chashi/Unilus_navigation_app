import '../../../../core/campus/silverest_campus_profile.dart';

class ActiveRouteViewModel {
  const ActiveRouteViewModel({required this.isOffline});

  final bool isOffline;

  String get satelliteAssetPath =>
      'assets/references/silverest_satellite_reference.jpeg';

  String get destinationName => 'Library Annex';

  String get etaLabel => '4 min';

  String get distanceLabel => '280 m';

  String get nextInstruction =>
      'Head north past the Student Centre, then keep left.';

  String get routeStatus => 'Live route preview';

  String get progressLabel => 'You are moving toward the next campus turn.';

  String get arrivalHint => 'Arrival window: about 7:21 PM';

  String get routeBody =>
      'This screen is the shape of the final phone-first navigation '
      'experience: movement-focused, readable while walking, and clear about '
      'what to do next.';

  List<String> get checkpoints => const [
        'Main Gate',
        'Student Centre',
        'Library Annex',
      ];

  GeoCoordinate get startPoint => SilverestCampusProfile.current.viewport.center;
}

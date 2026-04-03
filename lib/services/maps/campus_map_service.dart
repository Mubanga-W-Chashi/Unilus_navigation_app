import '../../core/campus/silverest_campus_profile.dart';

abstract class CampusMapService {
  Future<void> warmUp();

  bool get supportsInteractiveMap;

  String get providerName;

  Future<void> focusOnCampus(CampusViewport viewport);

  Future<void> openExternalMap({
    required String destinationName,
    required GeoCoordinate destination,
  });
}

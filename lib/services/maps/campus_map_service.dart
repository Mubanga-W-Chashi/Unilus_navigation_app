abstract class CampusMapService {
  Future<void> warmUp();

  bool get supportsInteractiveMap;

  String get providerName;
}

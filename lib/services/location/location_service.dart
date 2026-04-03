abstract class LocationService {
  Future<bool> isPermissionGranted();

  Future<bool> requestPermission();

  Future<LocationSnapshot?> getCurrentLocation();

  Stream<LocationSnapshot> watchPosition();
}

class LocationSnapshot {
  const LocationSnapshot({
    required this.latitude,
    required this.longitude,
  });

  final double latitude;
  final double longitude;
}

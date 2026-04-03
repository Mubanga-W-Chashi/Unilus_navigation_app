class GeoCoordinate {
  const GeoCoordinate({
    required this.latitude,
    required this.longitude,
  });

  final double latitude;
  final double longitude;
}

class CampusDestination {
  const CampusDestination({
    required this.name,
    required this.category,
    required this.isPopular,
  });

  final String name;
  final String category;
  final bool isPopular;
}

class CampusViewport {
  const CampusViewport({
    required this.center,
    required this.latitudeSpan,
    required this.longitudeSpan,
    required this.radiusMeters,
  });

  final GeoCoordinate center;
  final double latitudeSpan;
  final double longitudeSpan;
  final double radiusMeters;
}

class SilverestCampusProfile {
  const SilverestCampusProfile({
    required this.name,
    required this.city,
    required this.viewport,
    required this.destinations,
  });

  static const current = SilverestCampusProfile(
    name: 'Unilus Silverest Campus',
    city: 'Lusaka',
    viewport: CampusViewport(
      center: GeoCoordinate(
        latitude: -15.4206208,
        longitude: 28.311552,
      ),
      latitudeSpan: 0.010,
      longitudeSpan: 0.012,
      radiusMeters: 1200,
    ),
    destinations: [
      CampusDestination(
        name: 'Main Gate',
        category: 'Arrival',
        isPopular: true,
      ),
      CampusDestination(
        name: 'Administration Block',
        category: 'Services',
        isPopular: true,
      ),
      CampusDestination(
        name: 'Library Annex',
        category: 'Study',
        isPopular: true,
      ),
      CampusDestination(
        name: 'Student Centre',
        category: 'Community',
        isPopular: true,
      ),
      CampusDestination(
        name: 'Lecture Theatre Complex',
        category: 'Academics',
        isPopular: true,
      ),
      CampusDestination(
        name: 'Parking Zone',
        category: 'Transport',
        isPopular: false,
      ),
    ],
  );

  final String name;
  final String city;
  final CampusViewport viewport;
  final List<CampusDestination> destinations;
}

import 'package:flutter/material.dart';

import '../../../../core/campus/silverest_campus_profile.dart';
import '../../../../core/theme/app_colors.dart';

class CampusFocusCard extends StatelessWidget {
  const CampusFocusCard({
    super.key,
    required this.campusName,
    required this.city,
    required this.viewport,
    required this.destinations,
  });

  final String campusName;
  final String city;
  final CampusViewport viewport;
  final List<CampusDestination> destinations;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE8DDCF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.place_rounded, color: AppColors.forest),
              SizedBox(width: 10),
              Text(
                'Silverest focus',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            campusName,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'The app should default to $campusName in $city and keep everyday '
            'search, browse, and route behavior centered on campus rather than all of Lusaka.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _DataChip(
                label:
                    'Center ${viewport.center.latitude.toStringAsFixed(4)}, ${viewport.center.longitude.toStringAsFixed(4)}',
              ),
              _DataChip(label: 'Radius ${viewport.radiusMeters.toStringAsFixed(0)}m'),
              _DataChip(label: '${destinations.length} approved destinations'),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Initial campus destinations',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children:
                destinations
                    .map(
                      (destination) => _DataChip(
                        label: '${destination.name} • ${destination.category}',
                      ),
                    )
                    .toList(),
          ),
        ],
      ),
    );
  }
}

class _DataChip extends StatelessWidget {
  const _DataChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F5EF),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
      ),
    );
  }
}

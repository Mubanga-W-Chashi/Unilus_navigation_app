import 'dart:ui';

import 'package:flutter/material.dart';

import '../models/journey_stop.dart';
import 'route_connector.dart';
import 'route_stop_tile.dart';

class JourneyPreviewCard extends StatelessWidget {
  const JourneyPreviewCard({
    super.key,
    required this.heading,
    required this.stops,
  });

  final String heading;
  final List<JourneyStop> stops;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 2400),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        final bob = lerpDouble(8, -8, value) ?? 0;
        return Transform.translate(offset: Offset(0, bob), child: child);
      },
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF204B3E), Color(0xFF356C56)],
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x331F4D3D),
              blurRadius: 30,
              offset: Offset(0, 20),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.near_me_rounded, color: Colors.white),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    heading,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      height: 1.2,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            for (var index = 0; index < stops.length; index++) ...[
              RouteStopTile(stop: stops[index]),
              if (index < stops.length - 1) const RouteConnector(),
            ],
          ],
        ),
      ),
    );
  }
}

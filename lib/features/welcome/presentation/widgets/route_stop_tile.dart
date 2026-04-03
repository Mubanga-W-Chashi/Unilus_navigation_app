import 'package:flutter/material.dart';

import '../models/journey_stop.dart';

class RouteStopTile extends StatelessWidget {
  const RouteStopTile({super.key, required this.stop});

  final JourneyStop stop;

  @override
  Widget build(BuildContext context) {
    final markerColor = stop.isAccent
        ? const Color(0xFFC67B53)
        : Colors.white.withValues(alpha: 0.88);

    return Row(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: markerColor,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withValues(alpha: 0.40)),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                stop.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                stop.subtitle,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.78),
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

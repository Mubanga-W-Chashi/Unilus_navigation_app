import 'package:flutter/material.dart';

class MapTestingControlsCard extends StatelessWidget {
  const MapTestingControlsCard({
    super.key,
    required this.isOffline,
    required this.supportingText,
    required this.onSimulateOfflinePressed,
    required this.onSimulateOnlinePressed,
    required this.onOpenPermissionPressed,
    required this.onBackPressed,
  });

  final bool isOffline;
  final String supportingText;
  final VoidCallback onSimulateOfflinePressed;
  final VoidCallback onSimulateOnlinePressed;
  final VoidCallback onOpenPermissionPressed;
  final VoidCallback onBackPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
          Text(
            'Testing controls',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              ElevatedButton.icon(
                onPressed:
                    isOffline ? onSimulateOnlinePressed : onSimulateOfflinePressed,
                icon: Icon(
                  isOffline ? Icons.wifi_rounded : Icons.cloud_off_rounded,
                ),
                label: Text(
                  isOffline ? 'Restore online' : 'Simulate offline',
                ),
              ),
              OutlinedButton.icon(
                onPressed: onOpenPermissionPressed,
                icon: const Icon(Icons.location_searching_rounded),
                label: const Text('Open permission screen'),
              ),
              TextButton.icon(
                onPressed: onBackPressed,
                icon: const Icon(Icons.arrow_back_rounded),
                label: const Text('Back to welcome'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            supportingText,
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

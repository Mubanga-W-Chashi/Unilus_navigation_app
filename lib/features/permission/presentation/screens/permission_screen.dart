import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class PermissionScreen extends StatelessWidget {
  const PermissionScreen({
    super.key,
    required this.onAllowPressed,
    required this.onBackPressed,
    required this.onSimulateOfflinePressed,
  });

  final VoidCallback onAllowPressed;
  final VoidCallback onBackPressed;
  final VoidCallback onSimulateOfflinePressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: AppColors.peachTint,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Icon(
                      Icons.location_on_rounded,
                      color: AppColors.clay,
                      size: 34,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Location permission comes next.',
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'To guide people around campus properly, the app will need '
                    'access to the device location. This screen is the place '
                    'where the real permission flow will plug in later.',
                    style: theme.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'For now, this is a working placeholder so the startup flow '
                    'is real before GPS and Google Maps are added.',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: onAllowPressed,
                      icon: const Icon(Icons.my_location_rounded),
                      label: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Text(
                          'Allow location and continue',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: onSimulateOfflinePressed,
                      icon: const Icon(Icons.cloud_off_rounded),
                      label: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Text('Simulate offline state'),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton.icon(
                    onPressed: onBackPressed,
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: const Text('Back to welcome'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

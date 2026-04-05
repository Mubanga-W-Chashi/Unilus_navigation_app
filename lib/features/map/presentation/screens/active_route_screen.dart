import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../viewmodels/active_route_view_model.dart';

class ActiveRouteScreen extends StatelessWidget {
  const ActiveRouteScreen({
    super.key,
    required this.isOffline,
    required this.onBackPressed,
    required this.onEndRoutePressed,
    required this.onSimulateOfflinePressed,
    required this.onSimulateOnlinePressed,
  });

  final bool isOffline;
  final VoidCallback onBackPressed;
  final VoidCallback onEndRoutePressed;
  final VoidCallback onSimulateOfflinePressed;
  final VoidCallback onSimulateOnlinePressed;

  @override
  Widget build(BuildContext context) {
    final viewModel = ActiveRouteViewModel(isOffline: isOffline);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            viewModel.satelliteAssetPath,
            fit: BoxFit.cover,
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.30),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.54),
                ],
              ),
            ),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            _RoundActionButton(
                              icon: Icons.arrow_back_rounded,
                              onPressed: onBackPressed,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 14,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.92),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${viewModel.destinationName} • ${viewModel.etaLabel} • ${viewModel.distanceLabel}',
                                      style: const TextStyle(
                                        color: AppColors.ink,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      viewModel.routeStatus,
                                      style: const TextStyle(
                                        color: AppColors.forest,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.94),
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF7E2D4),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: const Icon(
                                  Icons.turn_slight_right_rounded,
                                  color: AppColors.clay,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  viewModel.nextInstruction,
                                  style: const TextStyle(
                                    color: AppColors.ink,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                    height: 1.25,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Column(
                            children: [
                              _RoundActionButton(
                                icon: Icons.my_location_rounded,
                                onPressed: () {},
                              ),
                              const SizedBox(height: 10),
                              _RoundActionButton(
                                icon: Icons.alt_route_rounded,
                                onPressed: () {},
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        const SizedBox(height: 32),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.96),
                            borderRadius: BorderRadius.circular(28),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Expanded(
                                    child: Text(
                                      'Route in progress',
                                      style: TextStyle(
                                        color: AppColors.ink,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 19,
                                      ),
                                    ),
                                  ),
                                  if (isOffline)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFFF3E8),
                                        borderRadius: BorderRadius.circular(999),
                                      ),
                                      child: const Text(
                                        'Offline',
                                        style: TextStyle(
                                          color: AppColors.clay,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                viewModel.routeBody,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              const SizedBox(height: 16),
                              const LinearProgressIndicator(
                                value: 0.42,
                                minHeight: 10,
                                backgroundColor: Color(0xFFE9E4DA),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.forest,
                                ),
                                borderRadius: BorderRadius.all(Radius.circular(999)),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                viewModel.progressLabel,
                                style: const TextStyle(
                                  color: AppColors.ink,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                viewModel.arrivalHint,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              const SizedBox(height: 16),
                              Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                children:
                                    viewModel.checkpoints
                                        .map(
                                          (checkpoint) => Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 8,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFF8F5EF),
                                              borderRadius: BorderRadius.circular(999),
                                            ),
                                            child: Text(
                                              checkpoint,
                                              style: const TextStyle(
                                                color: AppColors.ink,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                        )
                                        .toList(),
                              ),
                              const SizedBox(height: 18),
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed:
                                          isOffline
                                              ? onSimulateOnlinePressed
                                              : onSimulateOfflinePressed,
                                      icon: Icon(
                                        isOffline
                                            ? Icons.wifi_rounded
                                            : Icons.cloud_off_rounded,
                                      ),
                                      label: Text(
                                        isOffline
                                            ? 'Restore online'
                                            : 'Simulate offline',
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      onPressed: onEndRoutePressed,
                                      icon: const Icon(Icons.stop_circle_outlined),
                                      label: const Padding(
                                        padding: EdgeInsets.symmetric(vertical: 14),
                                        child: Text(
                                          'End route',
                                          style: TextStyle(fontWeight: FontWeight.w800),
                                        ),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.forest,
                                        foregroundColor: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundActionButton extends StatelessWidget {
  const _RoundActionButton({
    required this.icon,
    required this.onPressed,
  });

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.92),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: SizedBox(
          width: 50,
          height: 50,
          child: Icon(icon, color: AppColors.forest),
        ),
      ),
    );
  }
}

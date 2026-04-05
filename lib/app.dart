import 'package:flutter/material.dart';

import 'core/state/app_state.dart';
import 'core/state/app_state_controller.dart';
import 'core/theme/app_theme.dart';
import 'features/map/presentation/screens/active_route_screen.dart';
import 'features/map/presentation/screens/map_screen.dart';
import 'features/offline/presentation/screens/offline_screen.dart';
import 'features/permission/presentation/screens/permission_screen.dart';
import 'features/welcome/presentation/screens/welcome_screen.dart';

class UnilusNavigatorApp extends StatefulWidget {
  const UnilusNavigatorApp({super.key});

  @override
  State<UnilusNavigatorApp> createState() => _UnilusNavigatorAppState();
}

class _UnilusNavigatorAppState extends State<UnilusNavigatorApp> {
  late final AppStateController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AppStateController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Unilus Navigator',
      theme: AppTheme.light(),
      home: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final state = _controller.state;

          return switch (state.screen) {
            AppScreen.onboarding => WelcomeScreen(
              onPrimaryPressed: _controller.continueFromOnboarding,
              onSecondaryPressed: _controller.exploreCampus,
            ),
            AppScreen.permissionRequired => PermissionScreen(
              onAllowPressed: _controller.grantLocationPermission,
              onBackPressed: _controller.goToOnboarding,
              onSimulateOfflinePressed: _controller.markOffline,
            ),
            AppScreen.offline => OfflineScreen(
              onTryAgainPressed: _controller.restoreOnline,
              onBackPressed: _controller.goToOnboarding,
            ),
            AppScreen.mapReady => MapScreen(
              isOffline: state.isOffline,
              onBackPressed: _controller.goToOnboarding,
              onSimulateOfflinePressed: _controller.markOffline,
              onSimulateOnlinePressed: _controller.restoreOnline,
              onOpenPermissionPressed: _controller.goToPermissionFlow,
              onStartRoutePressed: _controller.startActiveRoute,
            ),
            AppScreen.activeRoute => ActiveRouteScreen(
              isOffline: state.isOffline,
              onBackPressed: _controller.returnToMap,
              onEndRoutePressed: _controller.returnToMap,
              onSimulateOfflinePressed: _controller.markOffline,
              onSimulateOnlinePressed: _controller.restoreOnline,
            ),
          };
        },
      ),
    );
  }
}

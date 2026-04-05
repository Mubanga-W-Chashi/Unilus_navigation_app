import 'package:flutter/foundation.dart';

import 'app_state.dart';

class AppStateController extends ChangeNotifier {
  AppState _state = const AppState.initial();

  AppState get state => _state;

  void continueFromOnboarding() {
    _setState(
      _state.copyWith(
        screen: AppScreen.permissionRequired,
        clearPreviousScreen: true,
      ),
    );
  }

  void exploreCampus() {
    _setState(
      _state.copyWith(
        screen: AppScreen.mapReady,
        clearPreviousScreen: true,
      ),
    );
  }

  void grantLocationPermission() {
    _setState(
      _state.copyWith(
        screen: AppScreen.mapReady,
        clearPreviousScreen: true,
      ),
    );
  }

  void goToOnboarding() {
    _setState(
      _state.copyWith(
        screen: AppScreen.onboarding,
        clearPreviousScreen: true,
      ),
    );
  }

  void goToPermissionFlow() {
    _setState(
      _state.copyWith(
        screen: AppScreen.permissionRequired,
        clearPreviousScreen: true,
      ),
    );
  }

  void startActiveRoute() {
    _setState(
      _state.copyWith(
        screen: AppScreen.activeRoute,
        clearPreviousScreen: true,
      ),
    );
  }

  void returnToMap() {
    _setState(
      _state.copyWith(
        screen: AppScreen.mapReady,
        clearPreviousScreen: true,
      ),
    );
  }

  void markOffline() {
    _setState(
      _state.copyWith(
        screen: AppScreen.offline,
        connectionStatus: ConnectionStatus.offline,
        previousScreen: _state.screen,
      ),
    );
  }

  void restoreOnline() {
    final fallbackScreen =
        _state.previousScreen == AppScreen.offline
            ? AppScreen.onboarding
            : (_state.previousScreen ?? AppScreen.mapReady);

    _setState(
      _state.copyWith(
        screen: fallbackScreen,
        connectionStatus: ConnectionStatus.online,
        clearPreviousScreen: true,
      ),
    );
  }

  void _setState(AppState nextState) {
    if (_state.screen == nextState.screen &&
        _state.connectionStatus == nextState.connectionStatus &&
        _state.previousScreen == nextState.previousScreen) {
      return;
    }

    _state = nextState;
    notifyListeners();
  }
}

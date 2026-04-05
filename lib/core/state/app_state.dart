enum AppScreen {
  onboarding,
  permissionRequired,
  offline,
  mapReady,
  activeRoute,
}

enum ConnectionStatus {
  online,
  offline,
}

class AppState {
  const AppState({
    required this.screen,
    required this.connectionStatus,
    this.previousScreen,
  });

  const AppState.initial()
      : screen = AppScreen.onboarding,
        connectionStatus = ConnectionStatus.online,
        previousScreen = null;

  final AppScreen screen;
  final ConnectionStatus connectionStatus;
  final AppScreen? previousScreen;

  bool get isOffline => connectionStatus == ConnectionStatus.offline;

  AppState copyWith({
    AppScreen? screen,
    ConnectionStatus? connectionStatus,
    AppScreen? previousScreen,
    bool clearPreviousScreen = false,
  }) {
    return AppState(
      screen: screen ?? this.screen,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      previousScreen:
          clearPreviousScreen ? null : previousScreen ?? this.previousScreen,
    );
  }
}

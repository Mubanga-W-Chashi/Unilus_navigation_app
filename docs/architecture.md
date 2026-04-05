# Architecture

## Purpose

This project uses a lightweight, scalable Flutter structure so the app can grow without collapsing back into one oversized file. The codebase should stay simple enough for a solo developer to learn from, while still respecting separation of concerns.

## Current Shape

```text
lib/
  app.dart
  main.dart
  core/
    campus/
    platform/
    state/
    theme/
  features/
    map/
      presentation/
        models/
        screens/
        viewmodels/
        widgets/
    offline/
    permission/
    welcome/
      presentation/
        models/
        screens/
        viewmodels/
        widgets/
```

## Folder Responsibilities

### `main.dart`

Application entry point only. Keep bootstrapping here minimal.

### `app.dart`

App-level wiring. This is where global app setup, theme application, and future top-level navigation/state entry should live.

### `core/`

Shared, cross-feature foundations.

Current use:
- campus profile and Silverest viewport data
- platform-aware experience rules
- theme colors
- theme configuration
- app screen definitions
- connection status definitions
- app state controller

Future use:
- constants
- shared utilities
- shared app state definitions
- reusable design tokens

### `features/`

Feature-first app organization. Each feature should own its own UI, presentation logic, and supporting models before anything is promoted to shared space.

Current feature:
- `welcome/`
- `permission/`
- `offline/`
- `map/`

Planned future features:
- `startup/`
- `destinations/`
- `routing/`

### `services/`

Application integrations with platform capabilities or external providers.

Current services:
- `location/`
- `maps/`

### `presentation/`

UI-facing layer for a feature.

#### `screens/`

Top-level pages/screens for the feature.

#### `widgets/`

Reusable UI pieces that support the feature screen.

#### `viewmodels/`

Presentation data and screen logic. Right now this project uses a very light viewmodel style. As the app grows, this can evolve into notifier/provider-based state handling without forcing a full rewrite.

#### `models/`

Simple UI data models that help keep widgets clean and avoid giant parameter lists or hardcoded screen data everywhere.

## Architecture Rules

- Keep `main.dart` tiny.
- Put feature-specific code in the feature folder first.
- Only move something into `core/` when at least two features need it.
- Keep widgets focused on rendering.
- Keep viewmodels focused on presentation decisions and screen data.
- Put platform or external integrations in `services/` when they arrive.
- Avoid overengineering early. Add layers only when they solve a real problem.

## Planned Next Structural Additions

These are expected as the app moves beyond onboarding:

```text
lib/
  services/
    location/
    maps/
  features/
    destinations/
    routing/
```

## Notes For Future Work

- Google Maps API integration should be introduced as a dedicated map feature plus supporting service/config work, not embedded randomly through UI files.
- The browser and desktop-style experience should stay useful even before the full mobile navigation surface is complete.
- Campus search and routing should default to Silverest-only behavior, with optional handoff to full Google Maps for off-campus journeys.
- The map feature now has two distinct responsibilities: a custom campus-browse foundation screen and a separate active route screen for live navigation behavior.
- This document should be updated whenever the project structure changes meaningfully.

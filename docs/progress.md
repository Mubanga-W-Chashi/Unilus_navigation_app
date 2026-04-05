# Progress

## Current Snapshot

Last updated: 2026-04-03

## Completed

- Replaced the default Flutter counter app with a custom Unilus onboarding experience
- Restructured the app away from a single-file setup into a scalable feature-first layout
- Added shared theme files under `core/theme`
- Added shared app state and controller files under `core/state`
- Split the welcome feature into screen, widgets, viewmodel, and UI models
- Reduced some of the heavier onboarding visual effects to improve emulator behavior
- Reworked onboarding scrolling to use a more stable `CustomScrollView` structure
- Built a state-driven startup flow with permission, offline, and map shell screens
- Connected onboarding CTAs to real state transitions
- Added manual offline/online simulation for app-flow testing on Windows and Android
- Expanded the map feature into its own screen, viewmodel, models, and widgets
- Added location and map service contracts to prepare for real integrations
- Added a Google Maps setup note so plugin integration has a documented path
- Added platform-aware landing behavior for browser-like surfaces, including a `Get app` prompt direction
- Added a Silverest campus profile so the map feature can stay campus-scoped
- Added map guidance for off-campus Google Maps handoff and future live route mode
- Made the `Get app` bottom sheet scroll-safe for constrained desktop window heights
- Added a branded Unilus map foundation screen with a green app bar, logo placeholder, and satellite-preview canvas
- Added a dedicated active route screen scaffold separate from the browse/foundation map experience
- Added local reference image assets so the current preview can visually approximate the future map surface before live Google Maps is wired in

## In Progress

- Stabilizing the onboarding screen behavior across emulator lifecycle events
- Preparing the map shell to receive Google Maps integration cleanly
- Turning the app and web product direction into a consistent experience strategy

## Known Issues

- Emulator logs still show debug-mode frame skips, which may be partly environment-related
- Scroll behavior needs to be validated again after the latest layout simplification
- Offline detection is still simulated manually and is not tied to real connectivity yet
- The actual Google Maps plugin and API-key setup have not been added yet
- The current satellite map area is still a reference-image preview, not a live interactive Google Map yet

## Next Recommended Build Step

Build the first real interactive map and route phase:

- choose the mobile map plugin integration moment carefully so Windows development remains safe
- add the Google Maps dependency and native platform setup
- connect the map shell to a real provider-backed map surface
- begin wiring location and permission services behind the UI
- upgrade the active route screen from scaffold to real moving navigation

## Important Planned Integrations

- Google Maps API integration is planned for the map phase and should be handled cleanly in feature/service structure

## Maintenance Note

This file should be updated whenever we make meaningful progress so the repo preserves project context even if chat history becomes unreliable.

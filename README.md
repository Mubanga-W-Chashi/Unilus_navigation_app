# Unilus_navigation_app
A Campus navigation app that assists visitors and students know exactly where to locate campus facilities with one press of a button
# Unilus Navigator

Unilus Navigator is a Flutter campus navigation app for the Unilus Silverest campus. The goal is to help students, visitors, and anyone new to the campus find where they need to go while making the experience feel calm, warm, and memorable.

## Project Docs

The project keeps its longer-term memory in `docs/` so progress is not lost when chat context gets crowded.

- [`docs/architecture.md`](docs/architecture.md): current app structure, responsibilities, and scaling rules
- [`docs/product_direction.md`](docs/product_direction.md): experience goals, audience, and design direction
- [`docs/progress.md`](docs/progress.md): what is done, what is in progress, and what comes next
- [`docs/google_maps_setup.md`](docs/google_maps_setup.md): how Google Maps should be introduced safely
- [`docs/web_strategy.md`](docs/web_strategy.md): app, web, and store-entry direction

## Current State

- The app has a structured Flutter codebase instead of a single `main.dart`
- The app now has a state-driven startup flow with onboarding, permission, offline, and map shell screens
- The current implemented feature set is a branded welcome flow, a custom Silverest-focused map foundation screen, and an active route screen scaffold
- The experience is now platform-aware, with web/app messaging and a `Get app` prompt direction for browser-like surfaces
- Offline/online behavior is manually simulated for now so it can be tested before real connectivity monitoring exists
- Google Maps API integration is planned as a dedicated phase, not an afterthought

## Flutter Resources

- [Flutter getting started](https://docs.flutter.dev/get-started)
- [Flutter cookbook](https://docs.flutter.dev/cookbook)
- [Flutter layout catalog](https://docs.flutter.dev/ui/layout)

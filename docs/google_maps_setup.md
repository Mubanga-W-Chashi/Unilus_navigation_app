# Google Maps Setup

## Purpose

This document records how Google Maps should be introduced into Unilus Navigator without disrupting the current Windows-based development flow.

## Current Status

- The map feature structure is ready.
- The app has a dedicated map screen and service contracts.
- The app now has Silverest campus focus data and a documented off-campus handoff idea.
- The map foundation currently uses a local satellite reference image as a visual stand-in for the future live map surface.
- The actual Google Maps plugin has not been added yet.

## Why The Plugin Is Not Added Yet

The current project is still actively exercised on Windows desktop as well as Android. A direct Google Maps mobile plugin integration should be introduced carefully so we do not accidentally break the desktop development loop while the core app is still being built.

## Integration Plan

### Step 1

Add the map plugin only when we are ready to verify mobile behavior immediately afterward.

### Step 2

Configure platform-specific API keys in the native Android and iOS project files.

### Step 3

Keep the current map shell as the fallback path for targets where the live map surface is not yet available.

### Step 4

Constrain the first map experience to Silverest campus:

- default center and viewport
- approved campus destinations
- campus-first search and route behavior

### Step 5

Move from placeholder map content to:

- live user location
- campus markers
- destination selection
- route preview and guidance
- optional handoff to full Google Maps for off-campus trips
- replace the current reference-image canvas with a real interactive satellite map

## Code Seams Already Prepared

- `lib/features/map/` owns the map UI and map presentation logic
- `lib/services/maps/` is where the map provider integration should live
- `lib/services/location/` is where device location access should live
- `lib/core/campus/` is where Silverest campus scope data now lives

## Reminder

When the plugin is added, update:

- `docs/progress.md`
- `docs/architecture.md`
- this file

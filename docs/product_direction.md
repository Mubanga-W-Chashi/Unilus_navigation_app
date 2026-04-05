# Product Direction

## Product Vision

Unilus Navigator should help people move around the Silverest campus with less stress and more confidence. The app should feel useful first, but also emotionally considerate, polished, and easy to trust.

## Product Surfaces

- Android app: flagship experience for live routing and moving-location navigation
- Web app: fast access for campus browsing, lightweight navigation, and iPhone fallback
- iOS app: still in production, with the web app covering access in the meantime

## Who The App Is For

- new students
- returning students navigating unfamiliar destinations
- campus visitors
- anyone who needs quick navigation support on campus

## Experience Goals

The app should feel:

- calm
- welcoming
- clear
- trustworthy
- a little delightful without being distracting

## Core UX Principles

### Clarity first

Users should immediately understand where they are, where they are going, and what to do next.

### Warmth without fluff

The interface should feel human and encouraging, but never vague or overly decorative at the cost of usability.

### Utility earns love

The product becomes memorable by solving a real problem smoothly. Visual personality should amplify usefulness, not replace it.

### Delight with intention

Animations, transitions, icons, mascots, and state pages should guide emotion and confidence, not just decorate the screen.

## Current Direction

The current onboarding/welcome screen establishes:

- a warm visual identity
- a trustworthy first impression
- a softer, more emotionally aware tone
- a campus-specific purpose

## Planned Product Phases

### Phase 1

App foundation and startup flow:
- onboarding
- startup states
- permission flow
- offline handling
- app shell routing
- manual offline simulation for testing before real connectivity monitoring

### Phase 2

Map foundation:
- Google Maps API integration
- map screen shell
- location permissions and user position
- Silverest campus bounds and approved-destination focus
- optional off-campus handoff to full Google Maps
- a branded Unilus browse screen instead of a direct Google Maps clone

### Phase 3

Navigation behavior:
- destination selection
- route preview
- campus destination data
- route guidance behavior
- live active route screen with moving user location, ETA, and next-turn guidance

### Phase 4

Deep customization:
- custom icons
- mascot/personality system
- richer state pages
- advanced motion polish
- more branded onboarding moments

## Brand and Personality Notes

- Keep the app approachable and grounded.
- Personalization should feel campus-aware, not generic.
- Mascots or emotionally expressive states should support reassurance, guidance, and delight.

## Product Boundaries

- The app should default to Silverest campus, not all of Lusaka.
- Campus destinations should come from our own approved list and data model.
- Off-campus trips can be handed off to full Google Maps instead of forcing Unilus Navigator to behave like a citywide maps product too early.

## Screen Roles

- Map foundation screen: search campus places, preview destinations, start routes, and keep the product feeling uniquely Unilus.
- Active route screen: focus on live movement, next action, ETA, and route progress while the user is walking.

## Update Rule

This document should be updated whenever the product direction, major UX priorities, or roadmap changes.

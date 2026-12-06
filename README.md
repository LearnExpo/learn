# LearnExpo

A responsive Flutter web experience for LearnExpo, a human development ecosystem that connects personal growth with contribution to the world.

## Run locally

```powershell
flutter pub get
flutter run -d chrome
```

## Architecture

- `lib/app` holds the application shell, Material 3 theme, and GoRouter orchestration.
- `lib/core` contains data models and reusable visual primitives.
- `lib/features/home` contains the public landing experience.

The launch site deliberately keeps content in typed local models. Replace the `Pillar` list and static editorial copy with CMS-backed repositories when launching the editorial workflow. GoRouter is already the navigation boundary for future public detail routes and authenticated product routes.

See [the architecture guide](docs/ARCHITECTURE.md) for the launch boundary, scalable content model, and production integration checklist.

## Product principles

- Inclusive: spiritual content centres universal values and presents traditions as context for reflection.
- Accessible: high-contrast themes, scalable layout, explicit semantics, keyboard-focusable buttons, and reduced-motion friendly native transitions.
- Fast: no remote fonts, videos, or heavyweight image payloads are required for the first paint.

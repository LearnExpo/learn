# LearnExpo web architecture

## Launch boundary

The launch is a narrative public website: it builds trust, explains the movement, lets visitors explore human-development dimensions, and converts interest into early-community sign-ups. It is intentionally distinct from the authenticated lifelong-growth product that follows.

```text
Public web experience
├── Narrative marketing routes
│   ├── /                    # cinematic homepage
│   ├── /pillars/:slug       # pillar detail pages (phase two)
│   ├── /resources/:slug     # editorial content (phase two)
│   └── /impact              # outcome stories (phase two)
├── Waitlist / contact capture
├── Content delivery boundary
│   └── CMS or API (introduced with editorial publishing)
└── Future authenticated ecosystem
    ├── learner dashboard
    ├── learning paths and practices
    ├── mentor and community spaces
    └── impact measurement
```

## Application structure

```text
lib/
├── app/
│   ├── learnexpo_app.dart           # app composition and GoRouter root
│   └── theme/learnexpo_theme.dart   # Material 3 themes and design tokens
├── core/
│   ├── models/pillar.dart           # typed pillar content model
│   └── widgets/visual_primitives.dart
│                                  # panels, buttons, section shell, visual art
├── features/
│   └── home/home_page.dart          # documentary-style public experience
└── main.dart
```

This uses a feature-first split. As the product expands, every feature owns its `data`, `domain`, and `presentation` folders. For example, `features/resources/data/resource_repository.dart` isolates CMS fetching from page widgets, while `features/resources/domain/resource.dart` remains UI-agnostic.

## Design system

- Material 3, with paired dark and light themes.
- Deep midnight and ivory surfaces, with mint, sky, sunrise, coral, and lavender as expressive accents.
- Responsive content rail: 1180 px maximum width and component-level breakpoints rather than desktop-only page layouts.
- Native Flutter animation primitives keep the initial web payload low while preserving motion, hover elevation, and transition polish.
- Reusable `PageSection`, `GlassPanel`, `GradientButton`, `Eyebrow`, and data-card primitives prevent visual drift.

## Routing and content evolution

`go_router` is installed at the application boundary. The initial route is a focused one-page narrative because the public launch needs a single clear conversion path. Add SEO-friendly public detail routes before publishing a large content library:

```dart
GoRoute(path: '/pillars/:slug', builder: ...)
GoRoute(path: '/resources/:slug', builder: ...)
GoRoute(path: '/impact', builder: ...)
```

Move static models into a repository backed by a headless CMS once non-developers need publishing control. Content records should include slug, title, editorial body, SEO metadata, related pillars, journey stage, image/alt text, author, locale, and publishing state.

## Production integrations to add before launch

1. Connect the waitlist dialog to a consent-aware CRM endpoint; include anti-spam protection and an explicit privacy link.
2. Configure deployment-time canonical URLs, sitemap generation, Open Graph images, and analytics with a privacy-respecting consent flow.
3. Serve responsive AVIF/WebP editorial media from a CDN. Keep a descriptive alt-text field mandatory in the CMS.
4. Add a CMS, email provider, error monitoring, and server-side form endpoint outside the Flutter client.
5. Validate keyboard navigation, contrast, text scaling, reduced motion, and screen-reader landmarks against the live build.

## Impact measurement model

Do not optimize the future product solely for enrollments. Track learner-selected outcomes with transparent consent: skills practised, habits sustained, projects completed, roles or ventures launched, mentoring relationships, volunteer hours, and environmental or community initiatives. Aggregate only anonymised impact reporting by default.

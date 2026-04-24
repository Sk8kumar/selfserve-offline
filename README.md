# PineOne Flutter Scaffold

This scaffold is organized for a Flutter app built on a Material 3 Expressive design system.

## Structure

- `lib/app/theme/tokens`: design tokens for color, type, spacing, radius, elevation, and shape.
- `lib/app/theme/components`: component-level theming contracts.
- `lib/app/theme/motion`: motion specs and durations for expressive transitions.
- `lib/app/theme/foundations`: the app-wide `ThemeData` assembly.
- `lib/features/design_system`: gallery and documentation screens for QA and design review.
- `test/golden`: visual regression coverage for core components.

## Notes

- Keep product features inside `lib/features`.
- Keep tokens and theme decisions inside `lib/app/theme`.
- Avoid hardcoding color, radius, or spacing values inside feature widgets.

## Deploy (Web)

This project is configured for Vercel static hosting.

1. Build for production:
   - `flutter build web --release`
2. Deploy:
   - `npx vercel --prod --yes`

Config is in `vercel.json` with output directory `build/web` and SPA rewrite to `index.html`.

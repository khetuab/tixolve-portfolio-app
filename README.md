# Tixolve — Official Mobile App

A premium Flutter showroom app for **Tixolve**, an Ethiopian software company.
Built with Material 3, Riverpod, and GoRouter.

## What's included

- **Splash → Onboarding → App Shell** with bottom navigation (Home, Services, Portfolio, Contact)
- **Home**: gradient hero, animated stats, featured-projects carousel, tech stack, testimonials, "Why Choose Tixolve"
- **Services**: 10 service cards (Flutter, iOS/Android, Backend, UI/UX, ERP, Automation, API, Maintenance, Consulting)
- **Portfolio**: category filter chips + project detail screen (tech used, screenshots, favorite button)
- **About**: story, mission/vision, core values, timeline, team, office
- **Contact**: phone/email/office/socials + validated contact form
- **Request a Project**: full quotation form (type, budget, timeline, description, file attachment)
- **Settings**: light/dark/system theme, English/Amharic language switch, notifications toggle
- **FAQ**: expandable questions
- **Floating AI assistant button** with a quick-actions sheet (quote / consultation / FAQ)
- Light & dark themes in your Blue / White / Black palette, with a subtle Ethiopian gold accent

## Project structure

```
lib/
  core/
    constants/      # colors, strings
    models/         # ServiceItem, ProjectItem, TestimonialItem, sample data
    providers/       # theme + locale Riverpod providers
    router/          # GoRouter setup
    theme/            # Material 3 light/dark ThemeData
  features/
    splash/ onboarding/ shell/ home/ services/ portfolio/
    about/ contact/ request_project/ settings/ faq/
  shared/widgets/     # GradientButton, SectionHeader, SoftCard, GlassCard, StatItem
  main.dart
```

## Getting it running

This project is delivered as Dart/Flutter source only (no Flutter SDK is available
in the environment that generated it, so it hasn't been `flutter pub get` / built here).
To run it:

1. Make sure the [Flutter SDK](https://docs.flutter.dev/get-started/install) is installed.
2. Create a fresh Flutter project shell and drop this code in:
   ```bash
   flutter create tixolve_app
   cd tixolve_app
   # replace the generated lib/, pubspec.yaml, analysis_options.yaml with the ones from this package
   ```
   (or just unzip this package directly into an empty folder and run `flutter create .`
   inside it to generate the missing `android/`, `ios/`, etc. platform folders.)
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run it:
   ```bash
   flutter run
   ```

## Notes / next steps

- **Sample content**: services, projects, testimonials, and FAQs live in
  `lib/core/models/models.dart` as static sample data — swap in a real API/CMS
  when the backend is ready.
- **Images**: `assets/images` is empty — drop in real photography (Addis Ababa
  skyline, team photos, project screenshots) and reference them in place of the
  current icon placeholders.
- **Localization**: a lightweight `AppText.t(key, locale)` lookup is included for
  English/Amharic. For full-app translation coverage, swap this for standard
  ARB-based `flutter_localizations` codegen.
- **AI assistant button**: currently opens a quick-actions sheet. Wire it to your
  support tool (WhatsApp Business API, Intercom, or a custom LLM backend).
- **Not yet built out as separate screens**: Blog and Careers were in the original
  spec but are left as extension points — they follow the same list/detail
  pattern as Portfolio, so they're straightforward to add.
- **Firebase / push notifications / offline support** need a `firebase_options.dart`
  tied to your actual Firebase project — add `firebase_core`, `firebase_analytics`,
  and `firebase_messaging` once you've created that project in the Firebase console.

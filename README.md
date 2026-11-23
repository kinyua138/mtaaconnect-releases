# MtaaConnect

Flutter marketplace foundation for discovering and connecting with local Kenyan businesses.

## Implemented

- Android, iOS, web, Windows, Linux, and macOS platform scaffolding.
- Feature-first source layout, Riverpod, GoRouter, and Material 3 light/dark themes.
- Branded splash and three-step onboarding using the reusable MtaaConnect logo asset.
- Supabase startup configuration through compile-time defines.
- Email sign-up, sign-in, password-reset request, auth-state provider, and sign-out.
- Private profile fetch/update through a Supabase repository and generated Freezed model.
- Public categories, owner-managed business/service schema, and verification-gated discovery with RLS.
- Business/service full-text search, category/county/neighbourhood filters, paginated results, detail pages, and WhatsApp contact links.
- Profile-table migration with an auth-user trigger and owner-only RLS.
- Unit and widget tests for config, model serialization, onboarding, auth preview, and discovery empty states.

Live authentication, profile, discovery, provider, enquiry, favourites, and review operations require a configured Supabase project and applied migrations. They have not been tested against a hosted Supabase project in this workspace. The client cannot publish or verify a business; a trusted moderation workflow must do that before a listing appears publicly. Notifications and administration remain future work. The app shows an honest empty state rather than invented business names, ratings, or verification claims.

The same Supabase project provides the account system across web and mobile/desktop builds. One account and profile follow the signed-in user across platforms, subject to the same row-level-security policies. Configure the same project URL and publishable key in every build, and never embed a service-role key.

## Requirements

- Flutter stable with Dart 3.8 or later.
- iOS builds require macOS and Xcode. Android builds require the Android SDK.
- The current workspace was verified with Flutter 3.35.5 and Dart 3.9.3. The requested Flutter 3.50 / Dart 3.14 toolchain was not installed or changed during setup.

Check local tooling with:

```bash
flutter doctor -v
```

## Run preview

No credentials are required to run the UI foundation:

```bash
flutter pub get
flutter run
```

## Configure Supabase

Create a Supabase project, then pass its project URL and publishable key at launch:

```bash
flutter run --dart-define=SUPABASE_URL=https://YOUR_PROJECT_ID.supabase.co --dart-define=SUPABASE_PUBLISHABLE_KEY=YOUR_PUBLISHABLE_KEY
```

Both values must be provided together. The publishable key is intended for client applications; never put a `service_role` key in the app. The migrations create the profiles, categories, businesses, and services tables. Anonymous discovery is limited to active categories and published, verified businesses with active services; owners can manage only their own business records. Storage policies and upload flows are not implemented yet.

Apply the versioned migrations after linking the Supabase CLI to your project:

```bash
supabase link --project-ref YOUR_PROJECT_ID
supabase db push
```

Configure the project's email confirmation and password recovery redirect URLs in Supabase before testing those email links.

## Validate

```bash
dart format lib test
flutter analyze
flutter test
```

Freezed and JSON serialization generators are installed for model work:

```bash
flutter pub run build_runner build
```

## Project layout

```text
lib/
	app/       Application composition, providers, routing, and theme
	core/      Cross-feature configuration
	features/  Feature-owned presentation and later domain/data layers
	shared/    Reusable visual components
test/        Unit and widget tests
```

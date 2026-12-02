# CINEMORA

**سینمورا | هر شب، یک انتخاب بهتر**

A Persian-first movie and series discovery product with a future licensed streaming layer.

## Product principles
- Discovery, search, watchlists and personalized recommendations first.
- Streaming only for content with documented distribution and playback rights.
- No scraping or unauthorized redistribution of third-party catalogs, artwork or video.
- Subscription entitlements are separate from third-party streaming licenses.

## Stack
- Flutter: Android and Web client
- Supabase/PostgreSQL: authentication, profiles, watchlists and catalog metadata
- Backend API: recommendation logic, subscription verification and provider integrations
- HLS/DASH playback with DRM where required by licensed providers

## Current milestone
Milestone 1: Flutter MVP shell with Persian RTL UI, sample catalog, search, genres, details and in-memory watchlist. Sample records are demonstration data, not a licensed catalog.

## Run locally
Install Flutter stable, then:

```bash
flutter pub get
flutter run -d chrome
# or
flutter run
```

## Security
No API keys are required for the local demo. Never commit Supabase service-role keys, payment secrets, DRM credentials or provider tokens. Keep production secrets server-side.

## Roadmap
1. Discovery MVP
2. Supabase auth and persistent user lists
3. Licensed metadata provider and artwork rights review
4. Recommendation service
5. Subscription and entitlement service
6. Licensed provider integrations and secure playback
7. Admin console, analytics and production hardening

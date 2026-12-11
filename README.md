# dmsapp

A clickable Android demo of the **DMS** delivery-rider app, built in Flutter.
It's screens and navigation only — no backend, no real login. It's meant to
show the flow and the look, not to do real work.

## Flow

Splash → Login → **Overview** (today's pickups) → Restaurant detail
A bottom bar switches between **Overview** and **Profile**.

The one thing that really works: the **Open in Google Maps** button on a
restaurant's detail screen launches the device's Google Maps (or browser) with
driving directions to that restaurant's Dubai location.

## First-time setup

The `android/` folder isn't committed. The GitHub Actions workflow builds the
APK in the cloud, or you can generate it locally:

```bash
flutter create . --platforms=android --project-name dmsapp --org com.deltrexgg
flutter pub get
flutter run
```

`flutter create .` only adds missing files; it won't touch the code in `lib/`.

## Project layout

```
lib/
  app.dart              MaterialApp + theme
  routes.dart           named routes (splash, login, main)
  theme/app_theme.dart  palette + Material 3 theme
  models/restaurant.dart
  data/demo_data.dart   the demo pickups (edit these)
  services/maps_launcher.dart  opens Google Maps directions
  widgets/              cards, stat tiles, the map + scooter animation
  screens/              splash, login, overview, detail, profile
```

## Adding or changing screens

- Change the demo pickups in `lib/data/demo_data.dart`.
- Add a top-level screen: create it in `lib/screens/`, then add a route in
  `lib/routes.dart`.
- Colours live in `lib/theme/app_theme.dart`.

When your Figma screens are final, the placeholders here get swapped for them.

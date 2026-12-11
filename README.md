# dmsapp

A clickable Android demo of the DMS app, built in Flutter. It has screens and navigation only. There is no backend and no real logic.

## First-time setup

The `android/` folder isn't committed yet. Generate it once from the repo root:

```bash
flutter create . --platforms=android --project-name dmsapp --org com.deltrexgg
flutter pub get
flutter run
```

`flutter create .` only adds files that are missing. It won't overwrite the existing `lib/` code.

## Flow (placeholder until the Figma wireframes are in)

Splash (2s) → Login → Home (list) → Detail

## Adding a screen

1. Create `lib/screens/<name>_screen.dart`.
2. Add a route name and an entry to `Routes.table` in `lib/routes.dart`.
3. Navigate with `Navigator.pushNamed(context, Routes.<name>)`.

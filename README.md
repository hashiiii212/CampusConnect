# CampusConnect (Flutter)

Flutter implementation of the **CampusConnect** mobile UI prototype
(`CampusConnect_Full_UI_360x800.html`): *Your Campus. Your Community. One App.*

## Screens

| # | Screen | File |
|---|--------|------|
| 1 | Login (validated email/password form, show/hide password) | `lib/screens/login_screen.dart` |
| 2 | Home dashboard (latest announcement, upcoming event, quick access, tip) | `lib/screens/home_screen.dart` |
| 3 | Events (All / Academic / Sports / Cultural filter chips) | `lib/screens/events_screen.dart` |
| 4 | Announcements feed | `lib/screens/announcements_screen.dart` |
| 5 | Profile (student details, menu, sign out) | `lib/screens/profile_screen.dart` |

`lib/screens/main_shell.dart` hosts the 4 tabs behind the shared bottom nav
(tab state is preserved with `IndexedStack`).

## Run it

This archive contains the Dart source only. Generate the platform folders once:

```bash
cd campus_connect
flutter create . --project-name campus_connect --org com.campusconnect
flutter pub get
flutter run
```

`flutter create .` keeps the existing `lib/`, `pubspec.yaml` and `test/`.

Run tests: `flutter test`

## Structure

```
lib/
  main.dart
  theme/       colors + text styles from the prototype's CSS variables
  models/      CampusEvent, Announcement, Student
  data/        mock_data.dart (static demo data)
  services/    auth_service.dart (stub - swap in Firebase Auth)
  widgets/     AppCard, PrimaryBanner, EventCard, AppBottomNav, ...
  screens/     the five screens + MainShell
  utils/       showToast() -> SnackBar
```

## Next steps (from the prototype notes)

- **Authentication:** add `firebase_auth`, run `flutterfire configure`, and
  implement `AuthService.signIn/signOut`.
- **Data:** replace `MockData` with Firestore/REST repositories.
- Placeholder features (Courses, Community, Search, Settings) currently show a
  "coming soon" toast, as in the prototype.
- Fonts: Inter is loaded via the `google_fonts` package (needs network on first
  run, or bundle the font files under `assets/`).

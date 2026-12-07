# Saathi — साथी 🧡
**A daily check-in & care companion for parents living alone in India — and the children who live far away.**

One Flutter codebase → **Android · iOS · Web · Windows · macOS · Linux**.
Bilingual (English / हिंदी), large-text mode, and an adaptive layout that switches between a bottom bar (phones), a navigation rail (tablets) and an extended sidebar (desktop / web).

![Saathi — Flutter app for Android, iOS, Web & Desktop](screenshots/banner.png)

## 📸 Screenshots
| | | | |
|---|---|---|---|
| ![Language](screenshots/01-language.png) | ![Onboarding](screenshots/02-onboarding.png) | ![Role](screenshots/03-role.png) | ![Login](screenshots/04-login.png) |
| ![Parent home](screenshots/05-parent.png) | ![Hindi](screenshots/06-parent_hi.png) | ![SOS](screenshots/07-sos.png) | ![Medicines](screenshots/08-medicines.png) |
| ![Add medicine](screenshots/09-addmed.png) | ![Family dashboard](screenshots/10-family.png) | ![Seva](screenshots/11-seva.png) | ![Booking](screenshots/12-booking.png) |
| ![Profile](screenshots/13-profile.png) | | | |

**Web / Desktop**

![Desktop dashboard](screenshots/14-desktop-web.png)

---

## 💡 The problem (why India needs this)
- Crores of young Indians have moved to metros or abroad for work, while their parents stay back in Lucknow, Patna, Indore, Kochi…
- India's 60+ population is already well over 10 crore and growing fast — many of them live alone or as an elderly couple.
- The daily worry for the child is simple: *"Did Mummy take her BP medicine? Is Papa okay — he didn't pick up my call."*
- Existing options are either expensive full-time elder-care services, or generic reminder apps that parents find confusing.

## ✨ The new concept
| Feature | What's new |
|---|---|
| **"Main theek hoon" daily check-in** | Parent presses one giant button once a day. Miss the deadline (e.g. 10 AM) → family gets a *Missed check-in* alert automatically. No calls, no nagging. |
| **Big-button medicine tracker** | Morning / afternoon / night grouping, one tap to mark taken. Family sees a live view + 7-day adherence chart. |
| **Seva — hyper-local verified helpers** | Book a police-verified helper near the parent for medicine pickup, bank & bills, doctor visits, home nurse or just companionship — priced per hour in ₹. |
| **One-tap SOS** | Alerts family + emergency contacts (108 / 112 pre-filled). |
| **Two roles, one app** | *Parent mode* is ultra-simple; *Family mode* is a dashboard. |
| **Bharat-first UX** | Hindi + English switch everywhere, large-text mode, +91 OTP login. |

## 📱 Screens (9)
1. Language selection (English, हिंदी; Bengali, Tamil, Telugu, Marathi coming soon)
2. Onboarding (3 slides)
3. Role selection — Parent / Family
4. Mobile + OTP login (demo: any 4 digits)
5. **Parent Home** — check-in button, mood, SOS, today's medicines, call family
6. **Family Dashboard** — live status, missed-check-in banner, stats, 7-day adherence chart, activity timeline, quick actions
7. **Medicines** — grouped by time of day, add-medicine dialog with time picker
8. **Seva** — filterable helper marketplace + booking bottom sheet
9. **Profile & Settings** — language, large text, check-in deadline, emergency contacts, switch role, logout

## 🏗️ Project structure
```
lib/
├── main.dart                  # App entry, theme, stage-based routing
├── l10n/strings.dart          # English + Hindi strings
├── data/models.dart           # Medicine, Helper, Activity, Booking…
├── data/mock_data.dart        # Demo data (works fully offline)
├── state/app_state.dart       # ChangeNotifier + InheritedNotifier (zero extra packages)
├── theme/app_theme.dart       # Material 3 saffron theme, light + dark
├── widgets/common.dart        # PageFrame, TwoColumn, SectionCard, LangToggle…
└── screens/
    ├── language_screen.dart   # First-run language picker
    ├── onboarding_screen.dart
    ├── role_select_screen.dart
    ├── login_screen.dart
    ├── home_shell.dart        # Adaptive nav: bottom bar / rail / sidebar
    ├── parent_home_screen.dart
    ├── family_dashboard_screen.dart
    ├── medicines_screen.dart
    ├── seva_screen.dart
    └── profile_screen.dart
```

## 🚀 Run it
Requires Flutter 3.24+.
```bash
# 1. generate the native platform folders (one time)
flutter create --org com.saathi --platforms=android,ios,web,windows,macos,linux .

# 2. get packages
flutter pub get

# 3. run on any target
flutter run -d chrome      # Web
flutter run -d android     # Android phone / emulator
flutter run -d ios         # iPhone (on a Mac)
flutter run -d windows     # Windows desktop
flutter run -d macos       # macOS desktop
flutter run -d linux       # Linux desktop

# release builds
flutter build apk --release
flutter build web --release
flutter build windows --release
```
Try resizing the web/desktop window to see the layout adapt.

## 🛣️ Roadmap (to make it production-ready)
- Firebase Auth phone OTP + Firestore for the family circle
- Cloud Function / cron that fires an FCM push when check-in is missed
- Voice check-in & reminders in Indian languages (e.g. Bhashini APIs)
- Fall detection & step count from phone sensors / smartwatch
- Razorpay / UPI payments for Seva bookings; helper KYC + police verification flow
- WhatsApp alerts for family members who don't install the app

## 🧑‍💻 Tech
Flutter · Dart 3 (records, patterns, switch expressions) · Material 3 · Mukta font (Latin + Devanagari) · Responsive / adaptive layouts · No third-party state libraries.

---
*Demo data only — names, numbers and helpers in the app are fictional sample data.*

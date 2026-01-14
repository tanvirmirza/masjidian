# Masjidian - Complete Implementation Guide

## Project Overview

Masjidian is a comprehensive Muslim lifestyle application built with Flutter, featuring mosque discovery, prayer tracking, mood-based Quranic ayah suggestions, daily reflection journaling, AR Qibla finder, and gamification features.

## Architecture

The application follows **Clean Architecture** with proper separation of concerns:

```
lib/
├── core/                    # Business logic & utilities
│   ├── config/             # Service locator & configuration
│   ├── constants/          # App-wide constants
│   ├── errors/             # Failure definitions
│   ├── extensions/         # Dart extensions
│   ├── theme/              # App theme definition
│   └── usecases/           # Base UseCase class
├── data/                    # Data layer
│   ├── datasources/        # Local & Remote data sources
│   │   ├── local/          # Hive storage
│   │   └── remote/         # API calls via Dio
│   ├── models/             # Data models (with Hive adapters)
│   └── repositories/       # Repository implementations
├── domain/                  # Business logic layer
│   ├── entities/           # Pure domain entities
│   ├── repositories/       # Abstract repository interfaces
│   └── usecases/           # Use cases (app features)
└── presentation/            # UI layer
    ├── bloc/               # BLoC state management
    ├── pages/              # Screens
    ├── routes/             # Navigation routing
    └── widgets/            # Reusable UI components
```

## Core Features Implemented

### 1. **Mosque Finder** (CF-01, CF-02)
- **Location:** `lib/presentation/pages/home/`
- **State Management:** `MosqueBloc`
- **Features:**
  - List view of nearby mosques
  - Map view (infrastructure ready)
  - Distance calculation using Geolocator
  - Mosque cards with ratings and crowd levels

### 2. **Prayer Time Display & Countdown** (CF-03, CF-04)
- **Entities:** `PrayerTime`, `Mosque`
- **Features:**
  - Jamaat time display for all 5 prayers
  - Active prayer window detection
  - Time remaining countdown
  - Imam verification & update capability

### 3. **Mood-Based Ayah Suggestion** (CF-06, CF-07)
- **Location:** `lib/presentation/pages/mood_ayah/`
- **State Management:** `AyahBloc`
- **Features:**
  - Mood selection (8 moods)
  - AI-driven ayah suggestion based on mood
  - Ayah display: Arabic, Translation, Tafsir, Audio
  - Share & Save functionality

### 4. **Daily Muhasabah Tracker** (CF-08)
- **Location:** `lib/presentation/pages/muhasabah/`
- **Features:**
  - 7 daily Islamic reflections
  - Mood tracking
  - Free-text personal reflection
  - Completion percentage calculation

### 5. **Prayer Habit Tracker** (CF-09, CF-14)
- **Location:** `lib/presentation/pages/prayer_tracker/`
- **State Management:** `PrayerTrackerBloc`
- **Features:**
  - Daily prayer check-off system
  - Prayer statistics dashboard
  - Jamaat attendance tracking
  - AI nudges for missed prayers

### 6. **Gamification** (CF-11)
- **Location:** `lib/presentation/pages/gamification/`
- **Features:**
  - Badge system (5 badge types)
  - Streak tracking (current & longest)
  - Achievement categories:
    - Fajr Champion
    - 7-Day / 30-Day Hero
    - Reflection Seeker
    - Mosque Regular

### 7. **Jamaat Crowdsourcing** (CF-12)
- **Crowd Levels:** Quiet, Moderate, Crowded
- **Status Chips:** Green, Yellow, Red
- **Real-time Input:** Musallis submit crowd levels

### 8. **AR Qibla Finder** (CF-13)
- **Location:** `lib/presentation/pages/ar_qibla/`
- **Features:**
  - Compass overlay with Qibla direction
  - Real-time calculation based on GPS
  - Cardinal direction display (N, E, S, W)
  - Custom compass painter

### 9. **Push Notifications** (CF-10)
- **Service:** Firebase Cloud Messaging
- **Notification Types:**
  - Prayer time reminders
  - Mood-based ayah of the day
  - Spiritual nudges
  - Badge achievements

### 10. **Contributor Info** (CF-16)
- **Location:** `lib/presentation/pages/contributor_info/`
- **Features:**
  - Team member profiles
  - Contact information
  - GitHub links
  - Contribution guidelines

## Data Models & Storage

### Hive Models (Local Storage)
All models are Hive-compatible with type IDs:

| Model | Type ID | Purpose |
|-------|---------|---------|
| UserModel | 0 | User authentication & profile |
| MosqueModel | 1 | Mosque information |
| PrayerTimeModel | 2 | Prayer times & Jamaat |
| AyahModel | 3 | Quranic verses |
| MuhasabahModel | 4 | Daily reflections |
| PrayerLogModel | 5 | Prayer tracking |
| BadgeModel | 6 | Achievement badges |
| StreakModel | 7 | Prayer streaks |

### Remote Data Sources
- **Mosque API:** `GET /mosques?lat=X&lng=Y`
- **Ayah API:** `GET /ayahs/mood?mood=X`
- **Prayer Times:** Integration with Aladhan API

## State Management (BLoC)

### MosqueBloc
```dart
Events:
  - GetNearbyMosquesEvent(latitude, longitude)
  - GetMosqueDetailsEvent(mosqueId)

States:
  - MosqueInitial
  - MosqueLoading
  - NearbyMosquesLoaded
  - MosqueDetailsLoaded
  - MosqueError
```

### AyahBloc
```dart
Events:
  - GetMoodBasedAyahEvent(mood)
  - GetAyahOfDayEvent()

States:
  - AyahInitial
  - AyahLoading
  - AyahLoaded
  - AyahError
```

### PrayerTrackerBloc
```dart
Events:
  - SavePrayerLogEvent(...)
  - GetPrayerLogsEvent(userId)

States:
  - PrayerTrackerInitial
  - PrayerTrackerLoading
  - PrayerLogSaved
  - PrayerLogsLoaded
  - PrayerTrackerError
```

## Theme System

### Colors
- **Primary:** Emerald Green (#2F855A)
- **Secondary:** Soft Blue (#4299E1)
- **Accent:** Beige (#F6AD55)
- **Background:** Light Gray (#F7FAFC)
- **Crowd Levels:** Green/Yellow/Red

### Typography
- **Font Family:** Urbanist
- **Text Scales:** Display, Headline, Title, Body, Label

## Navigation Routes

```dart
'/'              → Splash Screen
'/login'         → Login Page
'/signup'        → Sign Up Page
'/home'          → Home (Mosque List/Map)
'/mosque-detail' → Mosque Details
'/mood-ayah'     → Mood-Based Ayah
'/muhasabah'     → Daily Reflection
'/prayer-tracker'→ Prayer Habit Tracker
'/gamification'  → Badges & Streaks
'/ar-qibla'      → AR Qibla Finder
'/contributors'  → Team Information
'/settings'      → Settings
```

## Dependencies

### State Management
- `flutter_bloc: ^8.1.3` - BLoC pattern
- `bloc: ^8.1.1` - Core BLoC library

### Local Storage
- `hive: ^2.2.3` - NoSQL database
- `hive_flutter: ^1.1.0` - Flutter integration

### Security
- `flutter_secure_storage: ^9.0.0` - Secure token storage

### Networking
- `dio: ^5.3.1` - HTTP client
- `dartz: ^0.10.1` - Functional programming

### Location & Maps
- `geolocator: ^9.0.2` - GPS location
- `permission_handler: ^11.4.3` - Permissions
- `google_maps_flutter: ^2.5.0` - Map integration

### Firebase
- `firebase_core: ^2.24.2` - Core Firebase
- `firebase_messaging: ^14.6.7` - Push notifications
- `firebase_analytics: ^10.7.0` - Analytics

### Utilities
- `intl: ^0.19.0` - Internationalization
- `uuid: ^4.0.0` - UUID generation
- `equatable: ^2.0.5` - Value equality
- `get_it: ^7.6.0` - Service locator
- `table_calendar: ^3.0.9` - Calendar widget

## Setup Instructions

### 1. Flutter Setup
```bash
flutter pub get
flutter pub run build_runner build
```

### 2. Configure Firebase
- Add `google-services.json` (Android)
- Add `GoogleService-Info.plist` (iOS)

### 3. Generate Hive Adapters
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 4. Run the App
```bash
flutter run
```

## API Integration Guide

### Base Configuration
```dart
const String baseUrl = 'https://api.masjidian.com';
const int timeoutSeconds = 30;
```

### Example API Call Flow

1. **UI Layer (Page)** dispatches event
2. **BLoC** receives event
3. **UseCase** is invoked with params
4. **Repository** implements business logic
5. **DataSource** (local/remote) fetches data
6. **Model** is converted to **Entity**
7. **State** is emitted back to UI

### Error Handling

All API calls return `Either<Failure, Success>`:
- `Left(Failure)` - Error occurred
- `Right(Data)` - Success

Failure types:
- `ServerFailure` - API error
- `NetworkFailure` - No connection
- `CacheFailure` - Local storage error
- `ValidationFailure` - Input invalid
- `AuthenticationFailure` - Auth required

## Key Implementation Highlights

### 1. Location-Based Services
- Uses Geolocator for GPS
- Calculates Qibla direction mathematically
- Computes distance to mosques

### 2. Gamification Logic
- Streak calculation based on consecutive days
- Badge unlocking rules:
  - Fajr Champion: 10 Fajr prayers
  - 7-Day Hero: 7-day streak
  - Month Master: 30-day streak
  - Reflection Seeker: 10 Muhasabah entries
  - Mosque Regular: 50 Jamaat attendances

### 3. Mood to Ayah Mapping
- Moods: Calm, Anxious, Grateful, Sad, Joyful, Confused, Hopeful, Angry
- AI backend suggests relevant ayahs
- Fallback to curated ayah collection

### 4. Prayer Reminder System
- Firebase FCM for push notifications
- Local notifications via firebase_messaging
- Custom sound & vibration patterns

## Security & Privacy

- **Token Storage:** Flutter Secure Storage
- **User Data:** Encrypted at rest (Hive)
- **API Keys:** Environment variables
- **Privacy Policy:** Covers mood, attendance, location data

## Testing Strategy

### Unit Tests
- Entity equality (Equatable)
- UseCase parameter validation
- Repository logic

### Widget Tests
- Button interactions
- Form validation
- Navigation

### Integration Tests
- Full user flows
- Database persistence
- API interactions

## Deployment Checklist

- [ ] Firebase project created & configured
- [ ] API backend deployed
- [ ] Privacy policy published
- [ ] App signed for Android & iOS
- [ ] Screenshots & description ready
- [ ] Testers added for beta testing
- [ ] Analytics configured
- [ ] Crash reporting enabled

## Future Enhancements

1. **AI Spiritual Companion**
   - Daily personalized goals
   - Reflection prompts
   - Ayah suggestions based on history

2. **Leaderboard**
   - Global or local rankings
   - Community streaks

3. **Group Features**
   - Mosque circles
   - Prayer groups
   - Community challenges

4. **Prayer Times API**
   - Integration with Aladhan or Prayer Times API
   - Automatic jamaat time updates

5. **Advanced AR**
   - Full AR camera view
   - 3D mosque visualization
   - Live crowd overlays

## Support & Contribution

- **GitHub:** [masjidian/app](https://github.com/masjidian/app)
- **Issues:** Report bugs & feature requests
- **Contributing:** Fork, create feature branch, submit PR
- **Contact:** team@masjidian.com

---

**Version:** 1.0.0  
**Last Updated:** January 2026  
**Maintainer:** Masjidian Team

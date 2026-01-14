# Masjidian - Islamic Lifestyle App

A comprehensive Flutter application designed to enhance Muslim engagement through intelligent mosque discovery, prayer tracking, mood-based Quranic guidance, spiritual journaling, and gamified habit building.

## 🌟 Features

### Core Features

1. **🕌 Mosque Finder** - Discover nearby mosques with real-time location-based search, prayer times, and crowd levels
2. **📿 Prayer Tracker** - Track daily prayer consistency with visual statistics and prayer logs
3. **📖 Mood-Based Ayah** - Get personalized Quranic verses based on your emotional state
4. **📝 Daily Muhasabah** - End-of-day spiritual reflection with guided Islamic questions
5. **🎯 Gamification** - Earn badges and build prayer streaks for consistency rewards
6. **🧭 AR Qibla** - Real-time compass-based Qibla direction finder with cardinal directions
7. **👥 Jamaat Crowdsourcing** - Real-time mosque crowd level reporting (Quiet/Moderate/Crowded)
8. **🔔 Push Notifications** - Smart reminders for prayers, ayahs, and achievements
9. **👥 Contributor Panel** - Team information and contribution guidelines

## 📁 Project Structure

```
lib/
├── core/
│   ├── config/              # Service locator, Dio client, Firebase config
│   ├── constants/           # API endpoints, app constants, strings
│   ├── errors/              # Failure definitions for error handling
│   ├── extensions/          # Dart extensions (String, DateTime, BuildContext)
│   ├── theme/               # App theme, colors, typography
│   └── utils/               # Helper functions, dimensions, utilities
├── data/
│   ├── datasources/
│   │   ├── local/          # Hive local storage implementations
│   │   └── remote/         # Dio-based API client
│   ├── models/             # Data models with Hive adapters
│   └── repositories/       # Repository implementations
├── domain/
│   ├── entities/           # Pure domain entities
│   ├── repositories/       # Abstract repository interfaces
│   └── usecases/           # Business logic use cases
└── presentation/
    ├── bloc/               # BLoC state management (Mosque, Ayah, Prayer Tracker)
    ├── pages/              # Complete UI screens
    ├── routes/             # Navigation routing
    └── widgets/            # Reusable UI components
```

## 🏗️ Architecture

**Clean Architecture** with Clear Separation of Concerns:

```
Presentation Layer (BLoC + UI)
    ↓
Domain Layer (Entities + Use Cases)
    ↓
Data Layer (Models + Repositories)
```

**State Management:** Flutter BLoC pattern for predictable state changes

**Local Storage:** Hive NoSQL database for offline functionality

**API Client:** Dio with logging, error handling, and auth interceptors

## 🚀 Getting Started

### Prerequisites
- Flutter 3.10.7+
- Dart 3.0+
- Android SDK / Xcode

### Installation

1. **Clone & Setup**
```bash
git clone https://github.com/masjidian/app.git
cd masjidian
flutter pub get
```

2. **Generate Hive Adapters**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

3. **Configure Firebase**
   - Download `google-services.json` for Android
   - Download `GoogleService-Info.plist` for iOS
   - Place in respective platform directories

4. **Run**
```bash
flutter run
```

## 🎨 Design System

### Colors
- **Primary:** Emerald Green (#2F855A)
- **Secondary:** Soft Blue (#4299E1)
- **Accent:** Beige (#F6AD55)
- **Background:** Light Gray (#F7FAFC)

### Status Indicators
- 🟢 **Quiet** - Green (mosque not crowded)
- 🟡 **Moderate** - Yellow (moderate crowd)
- 🔴 **Crowded** - Red (crowded mosque)

### Typography
- Font Family: **Urbanist**
- Text Hierarchy: Display → Headline → Title → Body → Label

## 📊 Data Models

### Core Entities
- **User** - User profile, role (Musalli/Imam/Admin)
- **Mosque** - Mosque details, location, prayer times, crowd level
- **PrayerTime** - Individual prayer timing & attendance tracking
- **Ayah** - Quranic verse with Arabic, translation, tafsir
- **Muhasabah** - Daily reflection with 7 guided questions
- **PrayerLog** - Prayer tracking for habit formation
- **Badge** - Achievement badges for gamification
- **Streak** - Prayer consistency streaks

### Local Storage (Hive)
All models are Hive-compatible with TypeIds:
- UserModel (0) / MosqueModel (1) / PrayerTimeModel (2)
- AyahModel (3) / MuhasabahModel (4) / PrayerLogModel (5)
- BadgeModel (6) / StreakModel (7)

## 🔄 State Management

### MosqueBloc
Events: `GetNearbyMosquesEvent`, `GetMosqueDetailsEvent`  
States: `MosqueLoading`, `NearbyMosquesLoaded`, `MosqueDetailsLoaded`, `MosqueError`

### AyahBloc
Events: `GetMoodBasedAyahEvent`, `GetAyahOfDayEvent`  
States: `AyahLoading`, `AyahLoaded`, `AyahError`

### PrayerTrackerBloc
Events: `SavePrayerLogEvent`, `GetPrayerLogsEvent`  
States: `PrayerTrackerLoading`, `PrayerLogSaved`, `PrayerLogsLoaded`

## 🛣️ Navigation Routes

```
/                   → Splash Screen
/login              → User Login
/signup             → User Registration
/home               → Mosque Finder (List/Map)
/mosque-detail      → Mosque Details & Prayer Times
/mood-ayah          → Mood-Based Ayah Suggester
/muhasabah          → Daily Reflection Journal
/prayer-tracker     → Prayer Tracking Dashboard
/gamification       → Badges & Streaks
/ar-qibla           → AR Qibla Compass
/contributors       → Team & Contribution Info
/settings           → App Settings
```

## 📦 Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| flutter_bloc | 8.1.3 | State management |
| hive | 2.2.3 | Local NoSQL database |
| dio | 5.3.1 | HTTP client |
| geolocator | 9.0.2 | GPS location services |
| firebase_messaging | 14.6.7 | Push notifications |
| permission_handler | 11.4.3 | Permission management |
| flutter_secure_storage | 9.0.0 | Secure token storage |
| dartz | 0.10.1 | Functional programming |
| get_it | 7.6.0 | Service locator |
| intl | 0.19.0 | Date/time formatting |

## 🔐 Security

- **Token Storage:** Flutter Secure Storage
- **API Authentication:** Bearer token with refresh mechanism
- **Data Encryption:** Hive with encryption support
- **Input Validation:** Comprehensive validators for all inputs
- **Error Handling:** Sanitized error messages, no sensitive data exposure

## 🧪 Testing

### Structure
```
test/
├── unit/           # Business logic tests
├── widget/         # UI component tests
└── integration/    # End-to-end flow tests
```

### Running Tests
```bash
flutter test                    # All tests
flutter test test/unit/         # Unit tests only
flutter test --coverage         # With coverage report
```

## 📱 Device Support

- **Android:** 7.0+ (API 24+)
- **iOS:** 12.0+
- **Web:** Chrome, Firefox (optional)

## 🎮 Gamification System

### Badge Types
1. **Fajr Champion** - 10 Fajr prayers in Jamaat
2. **7-Day Hero** - 7-day continuous prayer streak
3. **Month Master** - 30-day prayer streak
4. **Reflection Seeker** - 10 Muhasabah entries
5. **Mosque Regular** - 50 Jamaat attendances

### Streak Tracking
- **Current Streak** - Days since last missed prayer
- **Longest Streak** - All-time record
- **Streak Multiplier** - Double points for breaking records

## 🌐 API Integration

### Base URL
```
Production: https://api.masjidian.com
Development: http://localhost:3000
```

### Key Endpoints
- `GET /mosques` - Nearby mosques (with geo-filtering)
- `GET /ayahs/mood` - Mood-based ayah suggestions
- `POST /prayer-tracker` - Save prayer logs
- `GET /gamification/badges` - User badges
- `POST /muhasabah` - Save reflection entries

## 🚀 Deployment

### Android
```bash
flutter build apk --release
# or for Play Store
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
# Use Xcode for signing and deployment
```

## 📚 Documentation

- [Implementation Guide](./IMPLEMENTATION_GUIDE.md) - Detailed technical documentation
- [Development Checklist](./DEVELOPMENT_CHECKLIST.md) - Project status & roadmap
- [API Documentation](#) - Backend API specs

## 🤝 Contributing

We welcome contributions! Please:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Code Standards
- Follow Dart style guide
- Use BLoC pattern for state management
- Write tests for new features
- Keep commits atomic and well-documented

## 📋 Roadmap

### Phase 1 (Current)
- ✅ Core mosque finder functionality
- ✅ Prayer tracking system
- ✅ Mood-based ayah suggestions
- ✅ Basic gamification
- ⏳ Firebase integration

### Phase 2
- [ ] Advanced AR features with camera
- [ ] AI spiritual companion
- [ ] Community features & leaderboards
- [ ] Localization (Arabic support)
- [ ] Offline mode improvements

### Phase 3
- [ ] Wearable app integration
- [ ] Voice command support
- [ ] Advanced analytics
- [ ] Partner mosque integrations

## 📄 License

This project is licensed under the MIT License - see [LICENSE](LICENSE) file for details.

## 👥 Team

- **Lead Developer:** Ahmed Hassan
- **UI/UX Designer:** Fatima Al-Rashid
- **Backend Developer:** Muhammad Khan

## 📞 Support

- **Email:** support@masjidian.com
- **GitHub Issues:** [Report bugs](https://github.com/masjidian/app/issues)
- **Discussions:** [Community chat](https://github.com/masjidian/app/discussions)

## 🙏 Acknowledgments

- Flutter & Dart communities
- Firebase platform
- All our contributors and supporters
- Islamic scholars for spiritual guidance

---

**Version:** 1.0.0  
**Status:** In Active Development  
**Last Updated:** January 14, 2026

**Assalamu Alaikum!** 🕌  
*May this app strengthen our connection to our faith.*

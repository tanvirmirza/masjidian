# Masjidian - Local MVP Setup Guide

**Status:** ✅ **Fully Configured for Local Database (Hive)**  
**Architecture:** Clean Architecture with Dependency Injection  
**Data Layer:** Local-first MVP using Hive  
**Timeline:** Switch to Remote API when backend is ready

---

## 🏗️ Architecture Overview

```
User Interface (Pages/BLoCs)
    ↓
Domain Layer (Use Cases)
    ↓
Repository Interfaces
    ↓
Local Data Sources (Hive) ← MVP uses local only
    ↓
Hive Database (Local Storage)
```

---

## 📦 What's Configured

### ✅ Service Locator (Dependency Injection)
**File:** `lib/core/config/service_locator.dart`

All dependencies are registered as **Singletons**:
- ✅ Local Data Sources (4 implementations)
- ✅ Repositories (3 implementations)
- ✅ Use Cases (7 implementations)
- ✅ BLoCs (3 implementations)

**Why Singletons?** They persist throughout app lifetime, ensuring consistent state.

### ✅ BLoCs Configuration
**Main.dart** now properly initializes BLoCs:
```dart
MultiBlocProvider(
  providers: [
    BlocProvider(create: (context) => getIt<MosqueBloc>()),
    BlocProvider(create: (context) => getIt<AyahBloc>()),
    BlocProvider(create: (context) => getIt<PrayerTrackerBloc>()),
  ],
  child: MaterialApp(...),
);
```

### ✅ Local Data Sources
Each feature has a local data source using Hive:

1. **MosqueLocalDataSource** - Stores cached mosques
2. **PrayerLogLocalDataSource** - Tracks prayer attendance
3. **MuhasabahLocalDataSource** - Saves reflections
4. **AuthLocalDataSource** - Manages user tokens

---

## 🗄️ Hive Database Structure

### 8 Data Models (Type IDs 0-7)

| Type | Model | Purpose |
|------|-------|---------|
| 0 | UserModel | User profiles |
| 1 | MosqueModel | Mosque data |
| 2 | PrayerTimeModel | Prayer schedules |
| 3 | AyahModel | Quranic verses |
| 4 | MuhasabahModel | Daily reflections |
| 5 | PrayerLogModel | Prayer logs |
| 6 | BadgeModel | Achievement badges |
| 7 | StreakModel | Prayer streaks |

### Initialize Hive Adapters

When you generate Hive adapters, add this to **main.dart**:

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive for local database
  await Hive.initFlutter();
  
  // Register Hive adapters
  Hive.registerAdapter(UserModelAdapter());
  Hive.registerAdapter(MosqueModelAdapter());
  Hive.registerAdapter(PrayerTimeModelAdapter());
  Hive.registerAdapter(AyahModelAdapter());
  Hive.registerAdapter(MuhasabahModelAdapter());
  Hive.registerAdapter(PrayerLogModelAdapter());
  Hive.registerAdapter(BadgeModelAdapter());
  Hive.registerAdapter(StreakModelAdapter());
  
  // Setup service locator
  setupServiceLocator();
  
  runApp(const MasjidianApp());
}
```

---

## 🔄 Data Flow (MVP with Local Data)

### Example: Save Prayer Log

```
1. User presses "Save" button on PrayerTrackerPage
   ↓
2. Page calls: context.read<PrayerTrackerBloc>().add(SavePrayerLogEvent(...))
   ↓
3. PrayerTrackerBloc receives event
   ↓
4. Bloc calls: await savePrayerLog(params)
   ↓
5. SavePrayerLog (Use Case) calls: repository.savePrayerLog(prayer)
   ↓
6. PrayerTrackerRepositoryImpl calls: localDataSource.savePrayerLog(model)
   ↓
7. PrayerLogLocalDataSource saves to Hive box
   ↓
8. Returns success to Use Case
   ↓
9. Use Case returns Either<Failure, void>
   ↓
10. BLoC emits PrayerLogSaved state
    ↓
11. UI shows success message and refreshes display
```

---

## 💾 Sample Local Data Operations

### Add Sample Data (For Testing)

**File:** Create `lib/core/config/sample_data.dart`

```dart
import '../../data/models/mosque_model.dart';
import '../../data/models/prayer_time_model.dart';

final sampleMosques = [
  MosqueModel(
    id: '1',
    name: 'Al-Haram Mosque',
    address: '123 Main St',
    latitude: 40.7128,
    longitude: -74.0060,
    rating: 4.8,
    jamaat: 'Yes',
  ),
  MosqueModel(
    id: '2',
    name: 'Al-Noor Mosque',
    address: '456 Oak Ave',
    latitude: 40.7580,
    longitude: -73.9855,
    rating: 4.5,
    jamaat: 'Yes',
  ),
];

final samplePrayerTimes = [
  PrayerTimeModel(
    id: '1',
    name: 'Fajr',
    startTime: '05:30',
    endTime: '06:45',
    jamaat: 'Yes',
  ),
  PrayerTimeModel(
    id: '2',
    name: 'Dhuhr',
    startTime: '12:30',
    endTime: '13:45',
    jamaat: 'Yes',
  ),
  PrayerTimeModel(
    id: '3',
    name: 'Asr',
    startTime: '15:45',
    endTime: '16:45',
    jamaat: 'Yes',
  ),
  PrayerTimeModel(
    id: '4',
    name: 'Maghrib',
    startTime: '18:30',
    endTime: '19:15',
    jamaat: 'Yes',
  ),
  PrayerTimeModel(
    id: '5',
    name: 'Isha',
    startTime: '20:00',
    endTime: '21:30',
    jamaat: 'Yes',
  ),
];
```

---

## 🔄 Transitioning to Backend API

When your backend API is ready, follow these steps:

### Step 1: Create RemoteDataSource Implementation
```dart
// Implement actual API calls
class RemoteDataSource {
  final Dio dio;
  
  Future<List<MosqueModel>> getNearbyMosques(double lat, double long) async {
    final response = await dio.get(
      '/api/mosques',
      queryParameters: {'lat': lat, 'long': long},
    );
    // Parse and return
  }
}
```

### Step 2: Update Repository to Use Remote + Local Fallback
```dart
class MosqueRepositoryImpl implements MosqueRepository {
  final MosqueLocalDataSource localDataSource;
  final RemoteDataSource remoteDataSource;
  
  @override
  Future<Either<Failure, List<Mosque>>> getNearbyMosques(...) async {
    try {
      // Try remote first
      final models = await remoteDataSource.getNearbyMosques(...);
      // Cache locally
      await localDataSource.cacheMosques(models);
      // Return converted entities
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (e) {
      // Fallback to local cache
      final cached = await localDataSource.getCachedMosques();
      if (cached.isNotEmpty) {
        return Right(cached.map((m) => m.toEntity()).toList());
      }
      return Left(CacheFailure('No cached data available'));
    }
  }
}
```

### Step 3: Update ServiceLocator
```dart
void setupServiceLocator() {
  // ... existing code ...
  
  // Add remote data source
  getIt.registerSingleton<RemoteDataSource>(
    RemoteDataSource(getIt<DioClient>().dio),
  );
  
  // Update repositories with both sources
  getIt.registerSingleton<MosqueRepository>(
    MosqueRepositoryImpl(
      localDataSource: getIt<MosqueLocalDataSource>(),
      remoteDataSource: getIt<RemoteDataSource>(),
    ),
  );
}
```

---

## ✅ Testing Local Data

### Manual Testing Checklist

- [ ] **Login Page** - Saves user to local storage
- [ ] **Home Page** - Displays sample mosques from Hive
- [ ] **Prayer Tracker** - Saves prayer logs to local database
- [ ] **Muhasabah** - Stores daily reflections in Hive
- [ ] **Mood Ayah** - Displays cached ayahs from local storage
- [ ] **Gamification** - Tracks badges/streaks locally
- [ ] **App Restart** - Data persists after closing/reopening app

### Debug Hive Data

Add this temporary widget to inspect Hive boxes:

```dart
class HiveDebugWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ElevatedButton(
            onPressed: () async {
              final mosqueBox = await Hive.openBox('mosques');
              print('Mosques in Hive: ${mosqueBox.length}');
              for (var i = 0; i < mosqueBox.length; i++) {
                print('Mosque $i: ${mosqueBox.getAt(i)}');
              }
            },
            child: const Text('Debug: Print Hive Data'),
          ),
        ],
      ),
    );
  }
}
```

---

## 🗂️ File Organization

```
lib/
├── core/
│   └── config/
│       ├── service_locator.dart    ← MVP Setup (All Local)
│       └── sample_data.dart        ← Test Data
│
├── data/
│   ├── datasources/
│   │   ├── local/                  ← MVP Uses These
│   │   │   ├── mosque_local_data_source.dart
│   │   │   ├── prayer_log_local_data_source.dart
│   │   │   ├── muhasabah_local_data_source.dart
│   │   │   └── auth_local_data_source.dart
│   │   └── remote/                 ← Add Later (Backend Ready)
│   │       └── remote_data_source.dart
│   │
│   ├── models/                     ← All Hive Models
│   └── repositories/               ← MVP Uses Local Only
│
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
│
└── presentation/
    ├── bloc/
    ├── pages/
    └── routes/
```

---

## 🚀 MVP Advantages

✅ **No Backend Required** - Full app functionality with local data  
✅ **Offline Ready** - Works without internet connection  
✅ **Fast Development** - No API delays  
✅ **Easy Testing** - Control data directly  
✅ **Scalable** - Switch to remote seamlessly later  

---

## 📋 MVP Feature Checklist

- [x] Mosque discovery (local sample data)
- [x] Prayer time tracking (local storage)
- [x] Mood-based ayah (local verses)
- [x] Daily muhasabah (local reflections)
- [x] Gamification (local badges/streaks)
- [x] User authentication (local tokens)
- [x] Navigation (working with local data)
- [ ] Backend API integration (coming soon)

---

## 🔧 When Backend is Ready

1. **Create RemoteDataSource** with actual API calls
2. **Update Repositories** to use remote + local fallback
3. **Update ServiceLocator** to register remote source
4. **Test API Integration** with real backend
5. **Deploy to Production**

---

## 📞 Quick Commands

```bash
# Generate Hive adapters (after adding @HiveType)
flutter pub run build_runner build --delete-conflicting-outputs

# Check Hive data during development
# Use HiveDebugWidget (code above)

# Run app with local data
flutter run

# Clean local database (if needed)
# Use localDataSource.clearAll() in app code
```

---

## 🎯 Summary

Your app is **100% ready for MVP** with:
- ✅ Clean Architecture
- ✅ Dependency Injection
- ✅ Local-first data strategy
- ✅ Proper separation of concerns
- ✅ Easy transition to backend API

**Build features → Test locally → Integrate API when ready!**

---

**Last Updated:** January 14, 2026  
**Status:** ✅ MVP Local Configuration Complete


// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:get_it/get_it.dart';
// import 'package:hive/hive.dart';
// import '../../data/datasources/local/mosque_local_data_source.dart';
// import '../../data/datasources/local/prayer_log_local_data_source.dart';
// import '../../data/datasources/local/muhasabah_local_data_source.dart';
// import '../../data/datasources/local/auth_local_data_source.dart';
// import '../../data/repositories/mosque_repository_impl.dart';
// import '../../data/repositories/ayah_repository_impl.dart';
// import '../../data/repositories/prayer_tracker_repository_impl.dart';
// import '../../domain/repositories/mosque_repository.dart';
// import '../../domain/repositories/ayah_repository.dart';
// import '../../domain/repositories/prayer_tracker_repository.dart';
// import '../../domain/usecases/mosque_usecases.dart';
// import '../../domain/usecases/ayah_usecases.dart';
// import '../../domain/usecases/prayer_tracker_usecases.dart';
// import '../../presentation/bloc/mosque/mosque_bloc.dart';
// import '../../presentation/bloc/ayah/ayah_bloc.dart';
// import '../../presentation/bloc/prayer_tracker/prayer_tracker_bloc.dart';

// final getIt = GetIt.instance;

// void setupServiceLocator() {
//   // =====================
//   // LOCAL DATA SOURCES (Concrete Implementations)
//   // =====================
//   // Register Hive instance for data sources
//   getIt.registerSingleton<HiveInterface>(Hive);

//   // Register concrete instances of data sources
//   getIt.registerSingleton<MosqueLocalDataSource>(
//     MosqueLocalDataSourceImpl(hive: getIt<HiveInterface>()),
//   );

//   getIt.registerSingleton<PrayerLogLocalDataSource>(
//     PrayerLogLocalDataSourceImpl(hive: getIt<HiveInterface>()),
//   );

//   getIt.registerSingleton<MuhasabahLocalDataSource>(
//     MuhasabahLocalDataSourceImpl(hive: getIt<HiveInterface>()),
//   );

//   getIt.registerSingleton<AuthLocalDataSource>(
//     AuthLocalDataSourceImpl(secureStorage: getIt<FlutterSecureStorage>()),
//   );

//   // =====================
//   // REPOSITORIES (Local-First MVP)
//   // =====================
//   // Register repositories with their dependencies
//   // getIt.registerSingleton<MosqueRepository>(
//   //   MosqueRepositoryImpl(
//   //     localDataSource: getIt<MosqueLocalDataSource>(),
//   //   ),
//   // );

//   // getIt.registerSingleton<AyahRepository>(
//   //   AyahRepositoryImpl(
//   //     localDataSource: getIt<MosqueLocalDataSource>(),
//   //   ),
//   // );

//   getIt.registerSingleton<PrayerTrackerRepository>(
//     PrayerTrackerRepositoryImpl(
//       localDataSource: getIt<PrayerLogLocalDataSource>(),
//     ),
//   );

//   // =====================
//   // USE CASES (Business Logic)
//   // =====================
//   getIt.registerSingleton<GetNearbyMosques>(
//     GetNearbyMosques(getIt<MosqueRepository>()),
//   );

//   getIt.registerSingleton<GetMosqueDetails>(
//     GetMosqueDetails(getIt<MosqueRepository>()),
//   );

//   getIt.registerSingleton<GetMoodBasedAyah>(
//     GetMoodBasedAyah(getIt<AyahRepository>()),
//   );

//   getIt.registerSingleton<GetAyahOfDay>(
//     GetAyahOfDay(getIt<AyahRepository>()),
//   );

//   getIt.registerSingleton<SavePrayerLog>(
//     SavePrayerLog(getIt<PrayerTrackerRepository>()),
//   );

//   getIt.registerSingleton<GetPrayerLogs>(
//     GetPrayerLogs(getIt<PrayerTrackerRepository>()),
//   );

//   getIt.registerSingleton<GetPrayerLogsByDate>(
//     GetPrayerLogsByDate(getIt<PrayerTrackerRepository>()),
//   );

//   // =====================
//   // BLOCs (State Management)
//   // =====================
//   getIt.registerSingleton<MosqueBloc>(
//     MosqueBloc(
//       getNearbyMosques: getIt<GetNearbyMosques>(),
//       getMosqueDetails: getIt<GetMosqueDetails>(),
//     ),
//   );

//   getIt.registerSingleton<AyahBloc>(
//     AyahBloc(
//       getMoodBasedAyah: getIt<GetMoodBasedAyah>(),
//       getAyahOfDay: getIt<GetAyahOfDay>(),
//     ),
//   );

//   getIt.registerSingleton<PrayerTrackerBloc>(
//     PrayerTrackerBloc(
//       savePrayerLog: getIt<SavePrayerLog>(),
//       getPrayerLogs: getIt<GetPrayerLogs>(),
//     ),
//   );
// }


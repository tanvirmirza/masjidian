import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:get_it/get_it.dart';
import 'core/config/service_locator.dart';
import 'core/theme/app_theme.dart';
import 'presentation/pages/splash/splash_page.dart';
import 'presentation/bloc/mosque/mosque_bloc.dart';
import 'presentation/bloc/ayah/ayah_bloc.dart';
import 'presentation/bloc/prayer_tracker/prayer_tracker_bloc.dart';
import 'presentation/routes/app_router.dart';

final getIt = GetIt.instance;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive for local database
  await Hive.initFlutter();
  
  // Setup service locator (dependency injection)
 // setupServiceLocator();
  
  runApp(const MasjidianApp());
}

class MasjidianApp extends StatelessWidget {
  const MasjidianApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<MosqueBloc>(),
        ),
        BlocProvider(
          create: (context) => getIt<AyahBloc>(),
        ),
        BlocProvider(
          create: (context) => getIt<PrayerTrackerBloc>(),
        ),
      ],
      child: MaterialApp(
        title: 'Masjidian',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        home: const SplashPage(),
        onGenerateRoute: AppRouter.onGenerateRoute,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

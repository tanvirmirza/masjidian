import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../pages/splash/splash_page.dart';
import '../pages/auth/login_page.dart';
import '../pages/home/home_page.dart';
import '../pages/mood_ayah/mood_ayah_page.dart';
import '../pages/muhasabah/muhasabah_page.dart';
import '../pages/prayer_tracker/prayer_tracker_page.dart';
import '../pages/gamification/gamification_page.dart';
import '../pages/ar_qibla/ar_qibla_page.dart';
import '../pages/contributor_info/contributor_info_page.dart';
import '../bloc/mosque/mosque_bloc.dart';
import '../bloc/ayah/ayah_bloc.dart';
import '../bloc/prayer_tracker/prayer_tracker_bloc.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (context) => const SplashPage());
      case '/login':
        return MaterialPageRoute(builder: (context) => const LoginPage());
      case '/signup':
        return MaterialPageRoute(builder: (context) => const LoginPage()); // TODO: Create SignupPage
      case '/home':
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => context.read<MosqueBloc>(),
              ),
            ],
            child: const HomePage(),
          ),
        );
      case '/mood-ayah':
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => context.read<AyahBloc>(),
              ),
            ],
            child: const MoodAyahPage(),
          ),
        );
      case '/muhasabah':
        return MaterialPageRoute(builder: (context) => const MuhasabahPage());
      case '/prayer-tracker':
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => context.read<PrayerTrackerBloc>(),
              ),
            ],
            child: const PrayerTrackerPage(),
          ),
        );
      case '/gamification':
        return MaterialPageRoute(builder: (context) => const GamificationPage());
      case '/ar-qibla':
        return MaterialPageRoute(builder: (context) => const ArQiblaPage());
      case '/contributors':
        return MaterialPageRoute(builder: (context) => const ContributorInfoPage());
      case '/settings':
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Settings')),
            body: const Center(child: Text('Settings Page - Coming Soon')),
          ),
        );
      case '/mosque-detail':
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Mosque Details')),
            body: const Center(child: Text('Mosque Detail Page - Coming Soon')),
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: Center(child: Text('No route for ${settings.name}')),
          ),
        );
    }
  }
}

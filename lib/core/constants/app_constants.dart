class AppConstants {
  // API Configuration
  static const String baseUrl = 'https://api.masjidian.com';
  static const String prayerTimesApiUrl = 'https://api.aladhan.com/v1';
  
  // Features
  static const String welcomeMessage = 'Assalamu Alaikum';
  static const String appName = 'Masjidian';
  
  // Default values
  static const int defaultTimeoutSeconds = 30;
  static const double defaultMapZoom = 14.0;
  
  // Prayers
  static const List<String> prayers = ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];
  
  // Moods
  static const List<String> moods = [
    'Calm',
    'Anxious',
    'Grateful',
    'Sad',
    'Joyful',
    'Confused',
    'Hopeful',
    'Angry'
  ];
  
  // Badges
  static const Map<String, String> badges = {
    'fajr_hero': 'Fajr Champion',
    'consistency_7': '7-Day Hero',
    'consistency_30': 'Month Master',
    'muhasabah_10': 'Reflection Seeker',
    'attendance_50': 'Mosque Regular',
  };
  
  // Muhasabah questions
  static const List<String> muhasabahQuestions = [
    'Did I pray Fajr in Jamaat?',
    'Did I recite Quran today?',
    'Did I help someone today?',
    'Did I control my anger?',
    'Did I make dua with sincere heart?',
    'Did I avoid backbiting?',
    'Did I reflect on my actions?',
  ];
  
  // Crowd levels
  static const Map<String, String> crowdLevels = {
    'quiet': '🟢 Quiet',
    'moderate': '🟡 Moderate',
    'crowded': '🔴 Crowded',
  };
}

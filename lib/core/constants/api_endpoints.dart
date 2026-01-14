class ApiEndpoints {
  // Auth endpoints
  static const String login = '/auth/login';
  static const String signup = '/auth/signup';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh-token';
  
  // Mosque endpoints
  static const String getMosques = '/mosques';
  static const String getMosqueDetails = '/mosques/{id}';
  static const String updateMosqueJamaat = '/mosques/{id}/jamaat';
  static const String submitCrowdLevel = '/mosques/{id}/crowd';
  
  // Jamaat endpoints
  static const String getJamaatTimes = '/jamaats';
  static const String updateJamaatTime = '/jamaats/{id}';
  
  // Ayah endpoints
  static const String getMoodBasedAyah = '/ayahs/mood';
  static const String getAyahOfDay = '/ayahs/daily';
  
  // User endpoints
  static const String getUserProfile = '/users/profile';
  static const String updateUserProfile = '/users/profile';
  static const String getUserStats = '/users/stats';
  
  // Attendance endpoints
  static const String markAttendance = '/attendance';
  static const String getAttendanceLog = '/attendance/log';
  
  // Muhasabah endpoints
  static const String submitMuhasabah = '/muhasabah';
  static const String getMuhasabahLog = '/muhasabah/log';
  
  // Prayer tracker endpoints
  static const String submitPrayerLog = '/prayer-tracker';
  static const String getPrayerStats = '/prayer-tracker/stats';
  
  // Gamification endpoints
  static const String getUserBadges = '/gamification/badges';
  static const String getUserStreaks = '/gamification/streaks';
  
  // Imam endpoints
  static const String verifyImam = '/imams/verify';
  static const String getImamDashboard = '/imams/dashboard';
}

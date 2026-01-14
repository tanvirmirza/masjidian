import 'dart:math';

import 'package:intl/intl.dart';

class DateTimeHelper {
  static String formatTime(DateTime dateTime) {
    return DateFormat('HH:mm').format(dateTime);
  }

  static String formatDate(DateTime dateTime) {
    return DateFormat('dd MMM yyyy').format(dateTime);
  }

  static String formatDateTime(DateTime dateTime) {
    return DateFormat('dd MMM yyyy HH:mm').format(dateTime);
  }

  static String formatDayOfWeek(DateTime dateTime) {
    return DateFormat('EEEE').format(dateTime);
  }

  static String timeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hours ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minutes ago';
    } else {
      return 'Just now';
    }
  }

  static Duration getRemainingTime(DateTime endTime) {
    return endTime.difference(DateTime.now());
  }

  static String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return '$hours:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    } else {
      return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
  }
}

class PrayerTimeHelper {
  static const List<String> prayers = [
    'Fajr',
    'Dhuhr',
    'Asr',
    'Maghrib',
    'Isha',
  ];

  static String getNextPrayer(List<DateTime> prayerTimes) {
    final now = DateTime.now();
    for (int i = 0; i < prayerTimes.length; i++) {
      if (prayerTimes[i].isAfter(now)) {
        return prayers[i];
      }
    }
    // If all prayers passed, next is Fajr tomorrow
    return 'Fajr (Tomorrow)';
  }

  static Duration getTimeUntilNextPrayer(List<DateTime> prayerTimes) {
    final now = DateTime.now();
    for (final prayerTime in prayerTimes) {
      if (prayerTime.isAfter(now)) {
        return prayerTime.difference(now);
      }
    }
    // Next Fajr is tomorrow
    final nextFajr = prayerTimes.first.add(const Duration(days: 1));
    return nextFajr.difference(now);
  }
}

class LocationHelper {
  static double calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadius = 6371; // Radius in kilometers

    final latDistance = _toRadian(lat2 - lat1);
    final lonDistance = _toRadian(lon2 - lon1);

    final a = (sin(latDistance / 2) * sin(latDistance / 2)) +
        (cos(_toRadian(lat1)) *
            cos(_toRadian(lat2)) *
            sin(lonDistance / 2) *
            sin(lonDistance / 2));

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    final distance = earthRadius * c;

    return distance;
  }

  static double _toRadian(double degree) {
    return degree * (3.14159 / 180);
  }

  static String formatDistance(double distanceInKm) {
    if (distanceInKm < 1) {
      return '${(distanceInKm * 1000).toStringAsFixed(0)} m';
    } else {
      return '${distanceInKm.toStringAsFixed(1)} km';
    }
  }
}

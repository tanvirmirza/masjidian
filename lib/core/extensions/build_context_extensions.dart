import 'package:flutter/material.dart';

extension BuildContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  
  TextTheme get textTheme => theme.textTheme;
  
  ColorScheme get colorScheme => theme.colorScheme;
  
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  
  Size get screenSize => mediaQuery.size;
  
  double get screenHeight => screenSize.height;
  
  double get screenWidth => screenSize.width;
  
  double get screenDiagonal => screenSize.diagonal;
  
  bool get isPortrait => mediaQuery.orientation == Orientation.portrait;
  
  bool get isLandscape => mediaQuery.orientation == Orientation.landscape;
  
  bool get isPhoneSize => screenWidth < 600;
  
  bool get isTabletSize => screenWidth >= 600 && screenWidth < 900;
  
  bool get isDesktopSize => screenWidth >= 900;
  
  void showSnackBar(String message, {Duration duration = const Duration(seconds: 2)}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
      ),
    );
  }
  
  void showSnackBarWithAction(
    String message, {
    required String actionLabel,
    required VoidCallback onAction,
    Duration duration = const Duration(seconds: 4),
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        action: SnackBarAction(
          label: actionLabel,
          onPressed: onAction,
        ),
      ),
    );
  }
}

extension SizeExtension on Size {
  double get diagonal => (width * width + height * height) / 2;
}

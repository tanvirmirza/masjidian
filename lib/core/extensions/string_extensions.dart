extension StringExtensions on String {
  bool get isValidEmail {
    const pattern =
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    final regex = RegExp(pattern);
    return regex.hasMatch(this);
  }

  bool get isValidPassword {
    return length >= 6;
  }

  bool get isValidPhone {
    const pattern = r'^[+]?[(]?[0-9]{1,4}[)]?[-\s.]?[(]?[0-9]{1,4}[)]?[-\s.]?[0-9]{1,9}$';
    final regex = RegExp(pattern);
    return regex.hasMatch(this);
  }

  String toCapitalized() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }

  String toTitleCase() {
    return split(' ')
        .map((word) => word.toCapitalized())
        .join(' ');
  }

  bool get isValidUrl {
    try {
      Uri.parse(this);
      return true;
    } catch (e) {
      return false;
    }
  }
}

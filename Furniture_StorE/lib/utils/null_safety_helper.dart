class NullSafetyHelper {
  static T valueOrDefault<T>(T? value, T defaultValue) {
    return value ?? defaultValue;
  }

  static String stringOrEmpty(String? value) {
    return value ?? '';
  }

  static int intOrZero(int? value) {
    return value ?? 0;
  }

  static double doubleOrZero(double? value) {
    return value ?? 0.0;
  }

  static List<T> listOrEmpty<T>(List<T>? value) {
    return value ?? [];
  }

 
  static void ifNotNull<T>(T? value, Function(T) action) {
    if (value != null) {
      action(value);
    }
  }

  
  static String safeToString(dynamic value) {
    return value?.toString() ?? '';
  }
}

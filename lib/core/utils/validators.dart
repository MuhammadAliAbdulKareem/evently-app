class AppValidators {
  AppValidators._();

  static final RegExp _emailRegex = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );

  static String? validateRequired(
    String? value, {
    String message = 'This field is required',
  }) {
    if (value == null || value.trim().isEmpty) {
      return message;
    }
    return null;
  }

  static String? validateEmail(
    String? value, {
    String emptyMessage = 'Email is required',
    String invalidMessage = 'Please enter a valid email address',
  }) {
    if (value == null || value.trim().isEmpty) {
      return emptyMessage;
    }
    if (!_emailRegex.hasMatch(value.trim())) {
      return invalidMessage;
    }
    return null;
  }

  static String? validatePassword(
    String? value, {
    int minLength = 6,
    String emptyMessage = 'Password is required',
    String? minLengthMessage,
  }) {
    if (value == null || value.isEmpty) {
      return emptyMessage;
    }
    if (value.length < minLength) {
      return minLengthMessage ??
          'Password must be at least $minLength characters';
    }
    return null;
  }

  static String? validateConfirmPassword(
    String? value,
    String? originalPassword, {
    String emptyMessage = 'Please confirm your password',
    String mismatchMessage = 'Passwords do not match',
  }) {
    if (value == null || value.isEmpty) {
      return emptyMessage;
    }
    if (value != originalPassword) {
      return mismatchMessage;
    }
    return null;
  }
}

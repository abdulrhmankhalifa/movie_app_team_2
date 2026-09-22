abstract class AppValidator {
  static String? nameValidator(
    String? name, {
    String? requiredMsg,
    String? tooShortMsg,
  }) {
    if (name == null || name.isEmpty) {
      return requiredMsg ?? 'Please enter your name';
    }
    if (name.length < 3) {
      return tooShortMsg ?? 'Name must be at least 3 characters';
    }
    return null;
  }

  static String? emailValidator(
    String? email, {
    String? requiredMsg,
    String? invalidMsg,
  }) {
    if (email == null || email.isEmpty) {
      return requiredMsg ?? 'Please enter your email';
    }
    // Must be a valid email ending with @gmail.com
    final gmailRegex = RegExp(
      r'^[a-zA-Z0-9._%+\-]+@gmail\.com$',
      caseSensitive: false,
    );
    if (!gmailRegex.hasMatch(email.trim())) {
      return invalidMsg ?? 'Please enter a valid Gmail address (example@gmail.com)';
    }
    return null;
  }

  static String? passwordValidator(
    String? password, {
    String? requiredMsg,
    String? tooShortMsg,
    String? noUpperMsg,
    String? noLowerMsg,
    String? noDigitMsg,
  }) {
    if (password == null || password.isEmpty) {
      return requiredMsg ?? 'Please enter your password';
    }
    if (password.length < 8) {
      return tooShortMsg ?? 'Password must be at least 8 characters';
    }
    if (!password.contains(RegExp(r'[A-Z]'))) {
      return noUpperMsg ?? 'Password must contain at least one uppercase letter';
    }
    if (!password.contains(RegExp(r'[a-z]'))) {
      return noLowerMsg ?? 'Password must contain at least one lowercase letter';
    }
    if (!password.contains(RegExp(r'[0-9]'))) {
      return noDigitMsg ?? 'Password must contain at least one number';
    }
    return null;
  }

  static String? confirmPasswordValidator(
    String? password, {
    String? confirmPassword,
    String? requiredMsg,
    String? matchMsg,
  }) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return requiredMsg ?? 'Please confirm your password';
    }
    if (confirmPassword != password) {
      return matchMsg ?? 'Passwords do not match';
    }
    return null;
  }

  /// Phone must be exactly 11 digits and start with "01".
  static String? validatePhoneNumber(
    String? phone, {
    String? requiredMsg,
    String? invalidMsg,
  }) {
    if (phone == null || phone.trim().isEmpty) {
      return requiredMsg ?? 'Please enter your phone number';
    }
    final clean = phone.trim();
    if (!RegExp(r'^01[0-9]{9}$').hasMatch(clean)) {
      return invalidMsg ??
          'Phone must be 11 digits and start with 01 (e.g. 01012345678)';
    }
    return null;
  }
}

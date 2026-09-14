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
    String? tooShortMsg,
    String? invalidMsg,
  }) {
    if (email == null || email.isEmpty) {
      return requiredMsg ?? 'Please enter your email';
    }
    if (email.length < 3) {
      return tooShortMsg ?? 'Email must be at least 3 characters';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      return invalidMsg ?? 'Please enter a valid email';
    }
    return null;
  }

  static String? passwordValidator(
    String? password, {
    String? requiredMsg,
    String? tooShortMsg,
  }) {
    if (password == null || password.isEmpty) {
      return requiredMsg ?? 'Please enter your password';
    }
    if (password.length < 6) {
      return tooShortMsg ?? 'Password must be at least 6 characters';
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

  static String? validatePhoneNumber(
    String? phone, {
    String? requiredMsg,
    String? invalidMsg,
  }) {
    if (phone == null || phone.trim().isEmpty) {
      return requiredMsg ?? 'Please enter your phone number';
    }
    final cleanPhone = phone.trim().replaceAll(RegExp(r'[\s-]'), '');
    if (!RegExp(r'^\+?[0-9]{10,15}$').hasMatch(cleanPhone)) {
      return invalidMsg ?? 'Please enter a valid phone number';
    }
    return null;
  }
}

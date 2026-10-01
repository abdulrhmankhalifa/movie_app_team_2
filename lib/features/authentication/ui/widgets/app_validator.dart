import '../../../../core/constants/authentication_constants.dart';

abstract class AppValidator {
  static String? nameValidator(
    String? name, {
    String? requiredMsg,
    String? tooShortMsg,
  }) {
    if (name == null || name.isEmpty) {
      return requiredMsg ?? ValidatorHardCoded.nameRequiredMsg;
    }
    if (name.length < 3) {
      return tooShortMsg ?? ValidatorHardCoded.nameTooShortMsg;
    }
    return null;
  }

  static String? emailValidator(
    String? email, {
    String? requiredMsg,
    String? invalidMsg,
  }) {
    if (email == null || email.isEmpty) {
      return requiredMsg ?? ValidatorHardCoded.emailRequiredMsg;
    }
    // Must be a valid email ending with @gmail.com
    final gmailRegex = RegExp(
      ValidatorHardCoded.emailRegExp,
      caseSensitive: false,
    );
    if (!gmailRegex.hasMatch(email.trim())) {
      return invalidMsg ?? ValidatorHardCoded.emailInvalidMsg;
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
      return requiredMsg ?? ValidatorHardCoded.passwordRequiredMsg;
    }
    if (password.length < 8) {
      return tooShortMsg ?? ValidatorHardCoded.passwordTooShortMsg;
    }
    if (!password.contains(RegExp(r'[A-Z]'))) {
      return noUpperMsg ?? ValidatorHardCoded.passwordNoUpperMsg;
    }
    if (!password.contains(RegExp(r'[a-z]'))) {
      return noLowerMsg ?? ValidatorHardCoded.passwordNoLowerMsg;
    }
    if (!password.contains(RegExp(r'[0-9]'))) {
      return noDigitMsg ?? ValidatorHardCoded.passwordNoDigitMsg;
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
      return requiredMsg ?? ValidatorHardCoded.confirmPasswordRequiredMsg;
    }
    if (confirmPassword != password) {
      return matchMsg ?? ValidatorHardCoded.confirmPasswordMatchMsg;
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
      return requiredMsg ?? ValidatorHardCoded.phoneNumberRequiredMsg;
    }
    final clean = phone.trim();
    if (!RegExp(ValidatorHardCoded.phoneNumberRegExp).hasMatch(clean)) {
      return invalidMsg ?? ValidatorHardCoded.phoneNumberInvalidMsg;
    }
    return null;
  }
}

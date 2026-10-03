abstract final class UserHardCoded {
  static const String id = "id";
  static const String name = "name";
  static const String email = "email";
  static const String phoneNumber = "phoneNumber";
  static const String avatar = "avatar";
  static const String favorites = "favorites";
}

abstract final class AuthHardCoded {
  static const String forgetPasswordReset =
      "Password reset email sent! Please check your inbox.";
  static const String forgetPassword = "Forget Password";
  static const String email = "Email";
  static const String verifyEmail = "Verify Email";
  static const String password = "Password";
  static const String login = 'Login';
  static const String loginWithGoogle = 'Login With Google';
  static const String or = 'OR';
  static const String register = 'Register';
  static const String name = 'Name';
  static const String confirmPassword = "Confirm Password";
  static const String phoneNumber = 'Phone Number';
  static const String createAccount = 'Create Account';
  static const String pickAvatar = 'Pick Avatar';
  static const String deleteAccount = 'Delete Account';
  static const String updateData = 'Update Data';
  static const String avatar = 'Avatar';
  static const String forgetPasswordQ = 'Forget Password ?';
  static const String dontHaveAccount = 'Don\'t Have Account ?';
  static const String alreadyHaveAccount = 'Already Have Account ?';
}

abstract final class ValidatorHardCoded {
  static const String nameRequiredMsg = 'Please enter your name';
  static const String nameTooShortMsg = 'Name must be at least 3 characters';
  static const String emailRequiredMsg = 'Please enter your email';
  static const String emailRegExp = r'^[a-zA-Z0-9._%+\-]+@gmail\.com$';
  static const String emailInvalidMsg =
      'Please enter a valid Gmail address (example@gmail.com)';
  static const String passwordRequiredMsg = 'Please enter your password';
  static const String passwordTooShortMsg =
      'Password must be at least 8 characters';
  static const String passwordNoUpperMsg =
      'Password must contain at least one uppercase letter';
  static const String passwordNoLowerMsg =
      'Password must contain at least one lowercase letter';
  static const String passwordNoDigitMsg =
      'Password must contain at least one number';
  static const String confirmPasswordRequiredMsg =
      'Please confirm your password';
  static const String confirmPasswordMatchMsg = 'Passwords do not match';
  static const String phoneNumberRequiredMsg = 'Please enter your phone number';
  static const String phoneNumberRegExp = r'^01[0-9]{9}$';

  static const String phoneNumberInvalidMsg =
      'Phone must be 11 digits and start with 01 (e.g. 01012345678)';
}

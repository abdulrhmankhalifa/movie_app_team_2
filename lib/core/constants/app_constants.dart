abstract final class AppConstants {
  static const String usersCollection = "users";
  static const String userIdKey = "userId";

  // 1. Authentication - Login
  static const String loginSuccess =
      'Welcome back! You have successfully logged in.';
  static const String loginFailed =
      'Invalid email or password. Please try again.';

  // 2. Authentication - Registration
  static const String registerSuccess =
      'Account created successfully! Welcome aboard.';
  static const String registerFailed =
      'Could not create account. Please check your details and try again.';

  // 3. Password Reset
  static const String resetPasswordSent =
      'Password reset link sent! Please check your email inbox.';
  static const String resetPasswordFailed =
      'Failed to send reset link. Please verify your email and try again.';

  // 4. Profile Management
  static const String profileUpdated =
      'Your profile has been updated successfully.';
  static const String profileUpdateFailed =
      'Failed to update profile. Please try again later.';

  // 5. Social Auth (Google)
  static const String googleAuthSuccess = 'Successfully signed in with Google.';
  static const String googleAuthFailed =
      'Google sign-in was cancelled or failed. Please try again.';
  // 6. Account Deletion
  static const String accountDeleted =
      'Your account has been permanently deleted.';
  static const String accountDeleteFailed =
      'Failed to delete account. You may need to re-authenticate first.';
}

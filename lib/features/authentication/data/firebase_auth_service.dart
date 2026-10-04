// ignore_for_file: unnecessary_nullable_for_final_variable_declarations

import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/sheared_prefrences/sheared_prefrences_srevice.dart';
import '../domain/entity/user_model.dart';
import 'firebase_firestore_auth_service.dart';

abstract class FirebaseAuthService {
  /// Login User
  static Future<User?> signin({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      ///this line to save the data of user if we needed to use any where
      UserModel.user = (await FirebaseFirestoreAuthService.getUserFromFirestore(
        credential.user!.uid,
      ))!;

      await SharedPrefService.setString(
        AppConstants.userIdKey,
        credential.user!.uid,
      );

      return credential.user;
    } on FirebaseAuthException catch (e) {
      ///The Hard Coded From Firebase Documentation
      if (e.code == 'user-not-found') {
        log('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        log('Wrong password provided for that user.');
      }
    } catch (e) {
      log(e.toString());
    }
    return null;
  }

  // login with google
  static Future<User?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn.instance
          .authenticate();
      //if user don't login with google
      if (googleUser == null) {
        return null;
      }

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      if (googleAuth.idToken == null) {
        throw "Failed to obtain Google ID token. Please verify Web Client ID configuration.";
      }

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );
      final firebaseUser = userCredential.user;

      if (firebaseUser == null) {
        return null;
      }

      final existingUser =
          await FirebaseFirestoreAuthService.getUserFromFirestore(
            firebaseUser.uid,
          );
      if (existingUser != null) {
        UserModel.user = existingUser;
        log("exist in firestore");
      } else {
        final newUser = UserModel(
          id: firebaseUser.uid,
          name:
              firebaseUser.displayName ??
              googleUser.displayName ??
              'New Google User',
          email: firebaseUser.email ?? googleUser.email,
          phoneNumber: firebaseUser.phoneNumber ?? '0100000000',
          avatar: '1',
          favorites: [],
        );

        await FirebaseFirestoreAuthService.registerUserInFirestore(newUser);
        UserModel.user = newUser;
        log("added to firestore");
      }

      await SharedPrefService.setString(
        AppConstants.userIdKey,
        firebaseUser.uid,
      );

      return firebaseUser;
    } on GoogleSignInException catch (e) {
      log("Google sign In error ${e.code}");
      throw "Google Sign-In failed [${e.code}]: ${e.description ?? e.toString()}";
    } on FirebaseAuthException catch (e) {
      log("Firebase Auth error ${e.code}");
      throw "Firebase Auth error [${e.code}]: ${e.message}";
    } catch (e) {
      log("Unexpected Error $e");
      rethrow;
    }
  }

  /// Helper method to authenticate with Google and return an AuthCredential
  static Future<AuthCredential?> getGoogleCredential() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn.instance
          .authenticate();
      if (googleUser == null) return null; // User canceled sign-in
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      if (googleAuth.idToken == null) {
        throw "Failed to obtain Google ID token. Please verify Web Client ID configuration.";
      }
      return GoogleAuthProvider.credential(idToken: googleAuth.idToken);
    } on GoogleSignInException catch (e) {
      log("Google sign-in error ${e.code}");
      throw "Google Sign-In failed [${e.code}]: ${e.description ?? e.toString()}";
    } catch (e) {
      log("Unexpected error getting Google credential: $e");
      rethrow;
    }
  }

  /// Create Account
  static Future<User?> signup({
    required String name,
    required String email,
    required String password,
    required String phoneNumber,
    required String avatar,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      UserModel.user = UserModel(
        id: credential.user!.uid,
        name: name,
        email: email,
        phoneNumber: phoneNumber,
        avatar: avatar,
        favorites: [],
      );

      /// add the user in firestore
      await FirebaseFirestoreAuthService.registerUserInFirestore(
        UserModel.user,
      );
      await SharedPrefService.setString(
        AppConstants.userIdKey,
        credential.user!.uid,
      );
      return credential.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw "The password provided is too weak.";
      } else if (e.code == 'email-already-in-use') {
        throw "The account already exists for that email.";
      }
    } catch (e) {
      rethrow;
    }
    return null;
  }

  /// reset password
  static Future<void> resetPassword({required String email}) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email.trim());
      log('check your email');
    } on FirebaseAuthException catch (e) {
      String errorMessage = 'Something went wrong';
      switch (e.code) {
        case 'invalid-email':
          errorMessage = 'Invalid email address.';
          break;
        case 'user-not-found':
          errorMessage =
              'There is no account associated with this email address.';
          break;
        case 'too-many-requests':
          errorMessage =
              'Too many attempts have been made; please try again later';
          break;
        default:
          errorMessage = e.message ?? 'An error occurred. Please try again.';
          break;
      }
      log('wrong: $errorMessage');
      throw errorMessage;
    } catch (e) {
      log('wrong: ${e.toString()}');
      rethrow;
    }
  }

  /// Delete Account
  static Future<void> deleteAccount({
    required AuthCredential credential,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      log('deleteAccount error: FirebaseAuth.instance.currentUser is null');
      throw 'No user is currently signed in to Firebase Auth.';
    }
    try {
      /// re auth
      await user.reauthenticateWithCredential(credential);
      await user.delete();
    } catch (e) {
      log('Error deleting account from Firebase Auth: ${e.toString()}');
      rethrow;
    }
  }

  static Future<void> logout(BuildContext context) async {
    try {
      // Clear all saved SharedPreferences data and userId key
      await SharedPrefService.remove(AppConstants.userIdKey);
      await SharedPrefService.clear();

      // Sign out from Firebase
      await FirebaseAuth.instance.signOut();
      if (!context.mounted) return;
      Navigator.pushReplacement(context, AppRouter.loginScreen);
    } catch (e) {
      rethrow;
    }
  }
}

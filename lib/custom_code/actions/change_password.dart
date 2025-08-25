// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:firebase_auth/firebase_auth.dart';

Future<bool> changePassword(
  String currentPassword,
  String newPassword,
) async {
  try {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      print('No user currently signed in.');
      return false;
    }

    final email = user.email;
    if (email == null) {
      print('Email is not available for the current user.');
      return false;
    }

    // Reauthenticate with current credentials
    final credential = EmailAuthProvider.credential(
      email: email,
      password: currentPassword,
    );

    await user.reauthenticateWithCredential(credential);

    // Update password
    await user.updatePassword(newPassword);

    print('Password updated successfully.');
    return true;
  } catch (e) {
    print('Password change failed: $e');
    return false;
  }
}

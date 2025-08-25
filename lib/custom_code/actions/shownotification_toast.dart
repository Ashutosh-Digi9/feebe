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

import 'index.dart'; // Imports other custom actions
import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '/auth/firebase_auth/auth_util.dart';

StreamSubscription? _notificationSubscription;
int? _previousDocCount;

Future shownotificationToast() async {
  // Schedule the listener to attach after a short delay so that runApp() can finish.
  Timer(Duration(seconds: 1), () async {
    // Wait until the current user is available, but don't block indefinitely.
    int attempts = 0;
    while (currentUserReference == null && attempts < 20) {
      await Future.delayed(Duration(milliseconds: 500));
      attempts++;
    }
    if (currentUserReference == null) {
      print(
          "User is still not logged in after waiting; aborting notification listener.");
      return;
    }

    final userDocRef = currentUserReference!;
    print(
        "Starting notification listener for user reference: ${userDocRef.path}");

    _notificationSubscription = FirebaseFirestore.instance
        .collection('Notifications')
        .snapshots()
        .listen((querySnapshot) {
      int currentDocCount = querySnapshot.docs.length;
      print("Current document count: $currentDocCount");

      // First snapshot: baseline only
      if (_previousDocCount == null) {
        _previousDocCount = currentDocCount;
        print("Initial document count stored: $_previousDocCount");
        return;
      }

      // Only consider if count increased
      if (currentDocCount > _previousDocCount!) {
        bool shouldShowToast = false; // ✅ show at most once per snapshot

        for (var change in querySnapshot.docChanges) {
          if (change.type != DocumentChangeType.added) continue;

          final docData = change.doc.data();
          if (docData == null) continue;

          final userRefs = docData['userref'];
          print("New document added with userref: $userRefs");

          if (userRefs is List) {
            final hasCurrentUser = userRefs.any(
              (ref) => ref is DocumentReference && ref == userDocRef,
            );
            if (hasCurrentUser) {
              shouldShowToast = true;
              break; // ✅ stop after first match
            }
          }
        }

        if (shouldShowToast) {
          // Only show a toast if app is in foreground
          final appState = WidgetsBinding.instance.lifecycleState;
          final inForeground = appState == AppLifecycleState.resumed;
          if (inForeground) {
            Fluttertoast.showToast(
              msg: "You Have A New Notification.",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.TOP,
            );
          } else {
            print("App not in foreground; skipping toast.");
          }
        } else {
          print("No added docs for current user in this snapshot.");
        }
      } else {
        print("No increase in document count detected.");
      }

      _previousDocCount = currentDocCount;
    });
  });

  // Return immediately so that main() isn't blocked.
  return;
}

// Optional: Call this function to cancel the listener when it's no longer needed.
void cancelNotificationSubscription() {
  print("Cancelling notification subscription.");
  _notificationSubscription?.cancel();
  _notificationSubscription = null;
}

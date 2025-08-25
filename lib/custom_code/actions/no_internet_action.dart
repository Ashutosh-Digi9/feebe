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

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'dart:async';

Future noInternetAction() async {
  bool isToastVisible = false;

  Connectivity().onConnectivityChanged.listen((ConnectivityResult result) {
    // Only show a toast if the app is in the resumed (foreground) state
    final appState = WidgetsBinding.instance.lifecycleState;
    final inForeground = appState == AppLifecycleState.resumed;

    if (result == ConnectivityResult.none) {
      if (inForeground && !isToastVisible) {
        isToastVisible = true;
        Fluttertoast.showToast(
          msg: "No internet connection",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.TOP,
        );
      }
    } else {
      // Reset so that next disconnect in foreground will show again
      isToastVisible = false;
    }
  });
}

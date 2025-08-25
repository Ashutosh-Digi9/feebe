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

import 'dart:async';
import 'dart:io' show InternetAddress, HttpClient;
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/foundation.dart' show kDebugMode;

class _NoInternetGuard {
  static StreamSubscription<ConnectivityResult>? connSub;
  static bool initialized = false;
  static String? lastGoodLocation;
}

Future<void> startNoInternetGuard(BuildContext context) async {
  if (_NoInternetGuard.initialized) return; // run once
  _NoInternetGuard.initialized = true;

  final router = GoRouter.of(context);
  const offlineRouteName = 'nointernetscreen'; // <-- your FlutterFlow page key

  // --- Helpers -------------------------------------------------------------

  // Cross-version current location:
  String _currentLocation(GoRouter r) {
    try {
      final info = r.routeInformationProvider.value; // RouteInformation
      // Newer Flutter exposes `uri`, older exposes `location`.
      final uriString = (info.uri).toString(); // works if `uri` exists
      if (uriString.isNotEmpty && uriString != 'null') return uriString;
      // Fallback for older SDKs:
      // ignore: deprecated_member_use
      return info.location ?? '';
    } catch (_) {
      return '';
    }
  }

  bool _isOnOffline() {
    final loc = _currentLocation(router).toLowerCase();
    // Be permissive (handles params/query or nested paths)
    return loc.contains('/$offlineRouteName');
  }

  // Mobile reachability check (DNS + 204 probe)
  Future<bool> _hasInternet() async {
    try {
      final lookup = await InternetAddress.lookup('example.com')
          .timeout(const Duration(seconds: 2));
      if (lookup.isEmpty || lookup.first.rawAddress.isEmpty) return false;

      final client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 3);
      final req = await client
          .getUrl(Uri.parse('https://clients3.google.com/generate_204'));
      final resp = await req.close();
      return resp.statusCode == 204;
    } catch (_) {
      return false;
    }
  }

  Future<void> _route({required bool online}) async {
    final current = _currentLocation(router);

    if (!online) {
      if (!_isOnOffline()) {
        _NoInternetGuard.lastGoodLocation = current;
        if (kDebugMode) {
          // print('Going offline → $offlineRouteName, saved: $current');
        }
        router.goNamed(offlineRouteName); // replace to avoid stacking
      }
      return;
    }

    // Back online: if we're on offline page, restore previous page
    if (_isOnOffline()) {
      final target = _NoInternetGuard.lastGoodLocation;
      if (target != null && target.isNotEmpty) {
        if (kDebugMode) {
          // print('Back online → restoring $target');
        }
        router.go(target); // exact path (keeps params/query)
        _NoInternetGuard.lastGoodLocation = null;
      }
    }
  }

  // --- Kick off ------------------------------------------------------------

  await _route(online: await _hasInternet()); // initial check

  _NoInternetGuard.connSub =
      Connectivity().onConnectivityChanged.listen((_) async {
    await _route(online: await _hasInternet());
  });
}

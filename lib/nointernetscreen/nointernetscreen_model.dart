import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/instant_timer.dart';
import 'nointernetscreen_widget.dart' show NointernetscreenWidget;
import 'package:flutter/material.dart';

class NointernetscreenModel extends FlutterFlowModel<NointernetscreenWidget> {
  ///  State fields for stateful widgets in this page.

  InstantTimer? instantTimer;
  // Stores action output result for [Custom Action - noInternetnavigation] action in nointernetscreen widget.
  bool? nointernetScreen;
  // Stores action output result for [Custom Action - noInternetnavigation] action in Button widget.
  bool? nointernetScreenfdfd;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    instantTimer?.cancel();
  }
}

import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'notification_v_iew_widget.dart' show NotificationVIewWidget;
import 'package:flutter/material.dart';

class NotificationVIewModel extends FlutterFlowModel<NotificationVIewWidget> {
  ///  Local state fields for this page.

  DateTime? date;

  bool viewpdf = false;

  bool viewdoc = false;

  bool viewmp3 = false;

  bool viewimage = false;

  bool viewppt = false;

  bool viewvideo = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in NotificationVIew widget.
  NotificationsRecord? notifications;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

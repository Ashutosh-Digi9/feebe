import '/flutter_flow/flutter_flow_util.dart';
import 'parentphoto_widget.dart' show ParentphotoWidget;
import 'package:flutter/material.dart';

class ParentphotoModel extends FlutterFlowModel<ParentphotoWidget> {
  ///  Local state fields for this component.

  bool uploaded = false;

  String? url;

  ///  State fields for stateful widgets in this component.

  bool isDataUploading_camera123 = false;
  FFUploadedFile uploadedLocalFile_camera123 =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_camera123 = '';

  bool isDataUploading_gallery1234 = false;
  FFUploadedFile uploadedLocalFile_gallery1234 =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_gallery1234 = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

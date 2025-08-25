import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'add_class_admin_widget.dart' show AddClassAdminWidget;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class AddClassAdminModel extends FlutterFlowModel<AddClassAdminWidget> {
  ///  Local state fields for this page.

  int? pageno = 0;

  bool selectAllTeachers = false;

  bool selectAllStudents = false;

  String? classname = '';

  bool creatingclass = false;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for className widget.
  FocusNode? classNameFocusNode;
  TextEditingController? classNameTextController;
  String? Function(BuildContext, String?)? classNameTextControllerValidator;
  String? _classNameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Please enter the class name';
    }

    return null;
  }
  // State field(s) for GridView widget.

  PagingController<DocumentSnapshot?, StudentsRecord>?
      gridViewPagingController2;
  Query? gridViewPagingQuery2;
  List<StreamSubscription?> gridViewStreamSubscriptions2 = [];

  // Stores action output result for [Backend Call - Create Document] action in createclass widget.
  SchoolClassRecord? classcreated;
  // Stores action output result for [Backend Call - Read Document] action in createclass widget.
  StudentsRecord? studentsele;

  @override
  void initState(BuildContext context) {
    classNameTextControllerValidator = _classNameTextControllerValidator;
  }

  @override
  void dispose() {
    classNameFocusNode?.dispose();
    classNameTextController?.dispose();

    gridViewStreamSubscriptions2.forEach((s) => s?.cancel());
    gridViewPagingController2?.dispose();
  }

  /// Additional helper methods.
  PagingController<DocumentSnapshot?, StudentsRecord> setGridViewController2(
    Query query, {
    DocumentReference<Object?>? parent,
  }) {
    gridViewPagingController2 ??= _createGridViewController2(query, parent);
    if (gridViewPagingQuery2 != query) {
      gridViewPagingQuery2 = query;
      gridViewPagingController2?.refresh();
    }
    return gridViewPagingController2!;
  }

  PagingController<DocumentSnapshot?, StudentsRecord>
      _createGridViewController2(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller =
        PagingController<DocumentSnapshot?, StudentsRecord>(firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryStudentsRecordPage(
          queryBuilder: (_) => gridViewPagingQuery2 ??= query,
          nextPageMarker: nextPageMarker,
          streamSubscriptions: gridViewStreamSubscriptions2,
          controller: controller,
          pageSize: 9,
          isStream: true,
        ),
      );
  }
}

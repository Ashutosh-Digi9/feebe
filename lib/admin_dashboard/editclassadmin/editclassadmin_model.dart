import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'editclassadmin_widget.dart' show EditclassadminWidget;
import 'package:flutter/material.dart';

class EditclassadminModel extends FlutterFlowModel<EditclassadminWidget> {
  ///  Local state fields for this page.

  int? pageno = 0;

  bool selectAllTeachers = false;

  bool selectAllStudents = false;

  DocumentReference? classteacher;

  List<DocumentReference> removedStudent = [];
  void addToRemovedStudent(DocumentReference item) => removedStudent.add(item);
  void removeFromRemovedStudent(DocumentReference item) =>
      removedStudent.remove(item);
  void removeAtIndexFromRemovedStudent(int index) =>
      removedStudent.removeAt(index);
  void insertAtIndexInRemovedStudent(int index, DocumentReference item) =>
      removedStudent.insert(index, item);
  void updateRemovedStudentAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      removedStudent[index] = updateFn(removedStudent[index]);

  List<DocumentReference> addstudentref = [];
  void addToAddstudentref(DocumentReference item) => addstudentref.add(item);
  void removeFromAddstudentref(DocumentReference item) =>
      addstudentref.remove(item);
  void removeAtIndexFromAddstudentref(int index) =>
      addstudentref.removeAt(index);
  void insertAtIndexInAddstudentref(int index, DocumentReference item) =>
      addstudentref.insert(index, item);
  void updateAddstudentrefAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      addstudentref[index] = updateFn(addstudentref[index]);

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - Read Document] action in editclassadmin widget.
  SchoolClassRecord? classSchool;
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

  // Stores action output result for [Backend Call - Read Document] action in Updateclass widget.
  StudentsRecord? parentuserNotify;
  // Stores action output result for [Backend Call - Read Document] action in Updateclass widget.
  StudentsRecord? parentuserNotifyremoved;

  @override
  void initState(BuildContext context) {
    classNameTextControllerValidator = _classNameTextControllerValidator;
  }

  @override
  void dispose() {
    classNameFocusNode?.dispose();
    classNameTextController?.dispose();
  }
}

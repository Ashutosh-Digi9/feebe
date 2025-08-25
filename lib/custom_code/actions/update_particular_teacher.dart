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

Future<List<TeacherListStruct>> updateParticularTeacher(
  List<TeacherListStruct> teacherList,
  DocumentReference? teacherRef,
  String? name,
  String? phoneNumber,
  String? image,
) async {
  if (teacherRef == null) return teacherList;

  List<TeacherListStruct> updatedList = [];

  for (final teacher in teacherList) {
    if (teacher.teachersId == teacherRef) {
      updatedList.add(TeacherListStruct(
        teacherName: name ?? teacher.teacherName,
        phoneNumber: phoneNumber ?? teacher.phoneNumber,
        emailId: teacher.emailId,
        teacherImage: image ?? teacher.teacherImage,
        teachersId: teacher.teachersId,
        userRef: teacher.userRef,
        isemail: teacher.isemail,
      ));
    } else {
      updatedList.add(teacher);
    }
  }

  return updatedList;
}

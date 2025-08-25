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

Future<List<ParentsDetailsStruct>> insertintoindex1(
  List<ParentsDetailsStruct>? parentListdetails,
  DocumentReference? useref,
  String? phoneNumber,
) async {
  if (parentListdetails == null) {
    return [];
  }

  int index = -1;

  // Try finding by userRef if it's available
  if (useref != null) {
    index =
        parentListdetails.indexWhere((element) => element.userRef == useref);
  }

  // If not found and phone number is available, search by phone
  if (index == -1 && phoneNumber != null && phoneNumber.isNotEmpty) {
    index = parentListdetails
        .indexWhere((element) => element.parentsPhone == phoneNumber);
  }

  // If still not found or already at index 1, return original list
  if (index == -1 || index == 1) {
    return parentListdetails;
  }

  final updatedList = List<ParentsDetailsStruct>.from(parentListdetails);
  final matchedItem = updatedList.removeAt(index);
  updatedList.insert(1, matchedItem);

  return updatedList;
}

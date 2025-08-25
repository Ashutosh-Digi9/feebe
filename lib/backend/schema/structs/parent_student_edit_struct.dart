// ignore_for_file: unnecessary_getters_setters
import '/backend/algolia/serialization_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ParentStudentEditStruct extends FFFirebaseStruct {
  ParentStudentEditStruct({
    DocumentReference? studentId,
    DateTime? dob,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _studentId = studentId,
        _dob = dob,
        super(firestoreUtilData);

  // "studentId" field.
  DocumentReference? _studentId;
  DocumentReference? get studentId => _studentId;
  set studentId(DocumentReference? val) => _studentId = val;

  bool hasStudentId() => _studentId != null;

  // "dob" field.
  DateTime? _dob;
  DateTime? get dob => _dob;
  set dob(DateTime? val) => _dob = val;

  bool hasDob() => _dob != null;

  static ParentStudentEditStruct fromMap(Map<String, dynamic> data) =>
      ParentStudentEditStruct(
        studentId: data['studentId'] as DocumentReference?,
        dob: data['dob'] as DateTime?,
      );

  static ParentStudentEditStruct? maybeFromMap(dynamic data) => data is Map
      ? ParentStudentEditStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'studentId': _studentId,
        'dob': _dob,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'studentId': serializeParam(
          _studentId,
          ParamType.DocumentReference,
        ),
        'dob': serializeParam(
          _dob,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static ParentStudentEditStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ParentStudentEditStruct(
        studentId: deserializeParam(
          data['studentId'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['Students'],
        ),
        dob: deserializeParam(
          data['dob'],
          ParamType.DateTime,
          false,
        ),
      );

  static ParentStudentEditStruct fromAlgoliaData(Map<String, dynamic> data) =>
      ParentStudentEditStruct(
        studentId: convertAlgoliaParam(
          data['studentId'],
          ParamType.DocumentReference,
          false,
        ),
        dob: convertAlgoliaParam(
          data['dob'],
          ParamType.DateTime,
          false,
        ),
        firestoreUtilData: FirestoreUtilData(
          clearUnsetFields: false,
          create: true,
        ),
      );

  @override
  String toString() => 'ParentStudentEditStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ParentStudentEditStruct &&
        studentId == other.studentId &&
        dob == other.dob;
  }

  @override
  int get hashCode => const ListEquality().hash([studentId, dob]);
}

ParentStudentEditStruct createParentStudentEditStruct({
  DocumentReference? studentId,
  DateTime? dob,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ParentStudentEditStruct(
      studentId: studentId,
      dob: dob,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ParentStudentEditStruct? updateParentStudentEditStruct(
  ParentStudentEditStruct? parentStudentEdit, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    parentStudentEdit
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addParentStudentEditStructData(
  Map<String, dynamic> firestoreData,
  ParentStudentEditStruct? parentStudentEdit,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (parentStudentEdit == null) {
    return;
  }
  if (parentStudentEdit.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && parentStudentEdit.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final parentStudentEditData =
      getParentStudentEditFirestoreData(parentStudentEdit, forFieldValue);
  final nestedData =
      parentStudentEditData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = parentStudentEdit.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getParentStudentEditFirestoreData(
  ParentStudentEditStruct? parentStudentEdit, [
  bool forFieldValue = false,
]) {
  if (parentStudentEdit == null) {
    return {};
  }
  final firestoreData = mapToFirestore(parentStudentEdit.toMap());

  // Add any Firestore field values
  parentStudentEdit.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getParentStudentEditListFirestoreData(
  List<ParentStudentEditStruct>? parentStudentEdits,
) =>
    parentStudentEdits
        ?.map((e) => getParentStudentEditFirestoreData(e, true))
        .toList() ??
    [];

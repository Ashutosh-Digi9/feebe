// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:intl/intl.dart';
import 'package:flutter/services.dart';
import '/flutter_flow/flutter_flow_util.dart'; // For FFAppState

class CalendarEditParent extends StatefulWidget {
  const CalendarEditParent({
    super.key,
    this.width,
    this.height,
    required this.initialDate,
    required this.studentRef,
  });

  final double? width;
  final double? height;
  final DateTime? initialDate;
  final DocumentReference studentRef;

  @override
  State<CalendarEditParent> createState() => _CalendarEditParentState();
}

class _CalendarEditParentState extends State<CalendarEditParent> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  // ---------- Helpers for FFAppState().parentStudentEditDob ----------

  List<ParentStudentEditStruct> get _list => FFAppState().parentStudentEditDob;

  int _findIndexByStudent(DocumentReference ref) {
    for (int i = 0; i < _list.length; i++) {
      if (_list[i].studentId == ref) return i;
    }
    return -1;
  }

  DateTime? _getDob(DocumentReference ref) {
    final idx = _findIndexByStudent(ref);
    return idx >= 0 ? _list[idx].dob : null;
  }

  void _upsertDob(DocumentReference ref, DateTime? dob) {
    FFAppState().update(() {
      final tmp = _list.toList(); // make a copy before mutating
      final idx = _findIndexByStudent(ref);
      if (idx >= 0) {
        tmp[idx] = ParentStudentEditStruct(
          studentId: tmp[idx].studentId,
          dob: dob,
        );
      } else {
        tmp.add(ParentStudentEditStruct(
          studentId: ref,
          dob: dob,
        ));
      }
      FFAppState().parentStudentEditDob = tmp;
    });
  }

  // ---------- Lifecycle ----------

  @override
  void initState() {
    super.initState();

    // Prefer any existing DOB from AppState; otherwise initialDate
    final existingDob = _getDob(widget.studentRef);
    final effectiveDob = existingDob ?? widget.initialDate;

    if (effectiveDob != null) {
      _controller.text = DateFormat('dd/MM/yyyy').format(effectiveDob);
      _upsertDob(widget.studentRef, effectiveDob);
    }

    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        _validateAndPersist(_controller.text);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  // ---------- Validation & Persistence ----------

  void _validateAndPersist(String raw) {
    final v = raw.trim();

    if (v.isEmpty) {
      _upsertDob(widget.studentRef, null);
      return;
    }

    try {
      final parts = v.split('/');
      if (parts.length == 3 &&
          parts[0].length == 2 &&
          parts[1].length == 2 &&
          parts[2].length == 4) {
        final day = int.parse(parts[0]);
        final month = int.parse(parts[1]);
        final year = int.parse(parts[2]);

        if (day < 1 || day > 31 || month < 1 || month > 12) {
          _upsertDob(widget.studentRef, null);
          return;
        }

        final date = DateTime(year, month, day);
        if (date.day == day && date.month == month && date.year == year) {
          _upsertDob(widget.studentRef, date);
          return;
        }
      }
    } catch (_) {
      // ignore parsing errors; fall through to null
    }

    _upsertDob(widget.studentRef, null);
  }

  // ---------- UI ----------

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width ?? 250,
      height: widget.height ?? 60,
      child: TextField(
        controller: _controller,
        focusNode: _focusNode,
        keyboardType: TextInputType.datetime,
        inputFormatters: [
          LengthLimitingTextInputFormatter(10),
          _AutoSlashFormatter(), // DD/MM/YYYY
        ],
        decoration: const InputDecoration(
          labelText: 'DOB *',
          hintText: 'DD/MM/YYYY',
          border: OutlineInputBorder(),
        ),
        onChanged: (val) {
          if (val.trim().isEmpty) {
            // Clear immediately when text fully deleted
            _upsertDob(widget.studentRef, null);
          }
        },
        onEditingComplete: () => _validateAndPersist(_controller.text),
      ),
    );
  }
}

// Auto-inserts slashes for DD/MM/YYYY and keeps caret stable while editing.
class _AutoSlashFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final raw = newValue.text;
    final digits = raw.replaceAll(RegExp(r'\D'), '');
    final clamped = digits.length > 8 ? digits.substring(0, 8) : digits;

    final buf = StringBuffer();
    for (int i = 0; i < clamped.length; i++) {
      if (i == 2 || i == 4) buf.write('/');
      buf.write(clamped[i]);
    }
    final formatted = buf.toString();

    // Map cursor by counting digits before it in raw
    int desiredDigitIndex = 0;
    final newCursor = newValue.selection.extentOffset.clamp(0, raw.length);
    for (int i = 0; i < newCursor; i++) {
      if (i < raw.length && RegExp(r'\d').hasMatch(raw[i])) {
        desiredDigitIndex++;
      }
    }
    if (desiredDigitIndex > clamped.length) desiredDigitIndex = clamped.length;

    int cursor = 0, seen = 0;
    while (cursor < formatted.length && seen < desiredDigitIndex) {
      if (RegExp(r'\d').hasMatch(formatted[cursor])) seen++;
      cursor++;
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: cursor),
    );
  }
}

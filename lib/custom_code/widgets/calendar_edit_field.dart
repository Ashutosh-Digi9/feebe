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

class CalendarEditField extends StatefulWidget {
  const CalendarEditField({
    super.key,
    this.width,
    this.height,
    required this.initialDate,
  });

  final double? width;
  final double? height;
  final DateTime? initialDate;

  @override
  State<CalendarEditField> createState() => _CalendarEditFieldState();
}

class _CalendarEditFieldState extends State<CalendarEditField> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    // Pre-populate controller with initialDate
    if (widget.initialDate != null) {
      _controller.text = DateFormat('dd/MM/yyyy').format(widget.initialDate!);
      FFAppState().update(() {
        FFAppState().selectedDate = widget.initialDate!;
      });
    }

    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        _validateAndSetDate(_controller.text);
      }
    });
  }

  void _validateAndSetDate(String value) {
    final v = value.trim();

    // If cleared, also clear AppState
    if (v.isEmpty) {
      FFAppState().update(() {
        FFAppState().selectedDate = null;
      });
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

        // Basic range checks
        if (day < 1 || day > 31 || month < 1 || month > 12) return;

        // Construct and validate
        final date = DateTime(year, month, day);
        if (date.day == day && date.month == month && date.year == year) {
          FFAppState().update(() {
            FFAppState().selectedDate = date;
          });
        }
      }
    } catch (_) {
      // Optional: add error handling or feedback
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width ?? 250,
      height: widget.height ?? 60,
      child: TextField(
        controller: _controller,
        focusNode: _focusNode,
        keyboardType: TextInputType.datetime, // friendlier keyboard on mobile
        inputFormatters: [
          LengthLimitingTextInputFormatter(10),
          AutoSlashFormatter(),
        ],
        decoration: const InputDecoration(
          labelText: 'DOB *',
          hintText: 'DD/MM/YYYY',
          border: OutlineInputBorder(),
        ),
        // Clear AppState instantly when user deletes everything
        onChanged: (val) {
          if (val.trim().isEmpty) {
            FFAppState().update(() {
              FFAppState().selectedDate = null;
            });
          }
        },
        onEditingComplete: () => _validateAndSetDate(_controller.text),
      ),
    );
  }
}

class AutoSlashFormatter extends TextInputFormatter {
  // Formats DD/MM/YYYY while preserving caret position.
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Extract digits
    final rawNew = newValue.text;
    final rawDigits = rawNew.replaceAll(RegExp(r'\D'), '');
    final clamped =
        rawDigits.length > 8 ? rawDigits.substring(0, 8) : rawDigits;

    // Rebuild with slashes
    final buf = StringBuffer();
    for (int i = 0; i < clamped.length; i++) {
      if (i == 2 || i == 4) buf.write('/');
      buf.write(clamped[i]);
    }
    final formatted = buf.toString();

    // Compute how many digit characters are before the new cursor in the raw input
    int desiredDigitIndex = 0;
    final newCursor = newValue.selection.extentOffset.clamp(0, rawNew.length);
    for (int i = 0; i < newCursor; i++) {
      if (i >= rawNew.length) break;
      if (RegExp(r'\d').hasMatch(rawNew[i])) desiredDigitIndex++;
    }
    if (desiredDigitIndex > clamped.length) {
      desiredDigitIndex = clamped.length;
    }

    // Map desired digit index to position in the formatted string (with slashes)
    int formattedCursor = 0;
    int seenDigits = 0;
    while (
        formattedCursor < formatted.length && seenDigits < desiredDigitIndex) {
      if (RegExp(r'\d').hasMatch(formatted[formattedCursor])) {
        seenDigits++;
      }
      formattedCursor++;
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formattedCursor),
    );
  }
}

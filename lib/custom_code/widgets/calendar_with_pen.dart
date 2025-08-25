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

class CalendarWithPen extends StatefulWidget {
  const CalendarWithPen({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  State<CalendarWithPen> createState() => _CalendarWithPenState();
}

class _CalendarWithPenState extends State<CalendarWithPen> {
  final TextEditingController _controller = TextEditingController();
  bool showTextField = true;

  @override
  void initState() {
    super.initState();
    // Initialize with current FFAppState date if already selected
    if (FFAppState().selectedDate != null) {
      _controller.text =
          DateFormat('dd/MM/yyyy').format(FFAppState().selectedDate!);
    }
  }

  void _handleDateChange(String value) {
    if (value.isEmpty) {
      // ✅ Clear the AppState if field is cleared
      FFAppState().selectedDate = null;
      return;
    }
    try {
      final parts = value.split('/');
      if (parts.length == 3 &&
          parts[0].length == 2 &&
          parts[1].length == 2 &&
          parts[2].length == 4) {
        final day = int.parse(parts[0]);
        final month = int.parse(parts[1]);
        final year = int.parse(parts[2]);

        // Basic range checks
        if (day < 1 || day > 31 || month < 1 || month > 12) return;

        // Construct and check valid date
        final date = DateTime(year, month, day);
        if (date.day == day && date.month == month && date.year == year) {
          FFAppState().selectedDate = date;
        }
      }
    } catch (_) {
      // Invalid date — silently ignore or add error handling if desired
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width ?? 250,
      height: widget.height ?? 60,
      child: Row(
        children: [
          Expanded(
            child: showTextField
                ? TextField(
                    controller: _controller,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(10),
                      AutoSlashFormatter(),
                    ],
                    decoration: const InputDecoration(
                      labelText: 'DOB *',
                      hintText: 'DD/MM/YYYY',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: _handleDateChange,
                  )
                : Text(
                    _controller.text.isEmpty
                        ? 'No date selected'
                        : _controller.text,
                    style: const TextStyle(fontSize: 16),
                  ),
          ),
          // IconButton(
          //   icon: const Icon(Icons.edit),
          //   onPressed: () {
          //     setState(() {
          //       showTextField = !showTextField;
          //     });
          //   },
          // ),
        ],
      ),
    );
  }
}

// ✅ This formatter adds slashes automatically after 2nd and 4th digits.
class AutoSlashFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    var digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), '');

    final buffer = StringBuffer();
    int selectionIndex = newValue.selection.end;

    for (int i = 0; i < digitsOnly.length; i++) {
      buffer.write(digitsOnly[i]);
      if ((i == 1 || i == 3) && i != digitsOnly.length - 1) {
        buffer.write('/');
        if (i < selectionIndex) selectionIndex++;
      }
    }

    final formatted = buffer.toString();

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(
          offset: selectionIndex.clamp(0, formatted.length)),
    );
  }
}

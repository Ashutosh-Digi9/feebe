import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'teacherprofiledeletedsuccesfully_model.dart';
export 'teacherprofiledeletedsuccesfully_model.dart';

class TeacherprofiledeletedsuccesfullyWidget extends StatefulWidget {
  const TeacherprofiledeletedsuccesfullyWidget({
    super.key,
    this.schoolref,
    this.indexoftab,
  });

  final DocumentReference? schoolref;
  final int? indexoftab;

  @override
  State<TeacherprofiledeletedsuccesfullyWidget> createState() =>
      _TeacherprofiledeletedsuccesfullyWidgetState();
}

class _TeacherprofiledeletedsuccesfullyWidgetState
    extends State<TeacherprofiledeletedsuccesfullyWidget> {
  late TeacherprofiledeletedsuccesfullyModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model =
        createModel(context, () => TeacherprofiledeletedsuccesfullyModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(
        Duration(
          milliseconds: 2000,
        ),
      );

      context.pushNamed(
        ClassDashboardWidget.routeName,
        queryParameters: {
          'schoolref': serializeParam(
            widget.schoolref,
            ParamType.DocumentReference,
          ),
          'tabindex': serializeParam(
            widget.indexoftab,
            ParamType.int,
          ),
        }.withoutNulls,
      );
    });
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width * 1.0,
      height: 200.0,
      decoration: BoxDecoration(
        color: Color(0xFFE4EBF8),
        boxShadow: [
          BoxShadow(
            blurRadius: 12.0,
            color: Color(0x33000000),
            offset: Offset(
              1.0,
              1.0,
            ),
            spreadRadius: 2.0,
          )
        ],
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            'Profile has been deleted ',
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.nunito(
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).text1,
                  fontSize: 16.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
          ),
          Container(
            width: 60.0,
            height: 60.0,
            decoration: BoxDecoration(
              color: Color(0xFFD7F9CB),
              shape: BoxShape.circle,
            ),
            child: Padding(
              padding: EdgeInsets.all(9.0),
              child: FlutterFlowIconButton(
                borderRadius: 38.0,
                fillColor: Color(0xFF4BA22E),
                icon: Icon(
                  Icons.check,
                  color: FlutterFlowTheme.of(context).info,
                  size: 25.0,
                ),
                onPressed: () {
                  print('IconButton pressed ...');
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/category_chip/category_chip_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'form_section_child_model.dart';
export 'form_section_child_model.dart';

class FormSectionChildWidget extends StatefulWidget {
  const FormSectionChildWidget({super.key});

  @override
  State<FormSectionChildWidget> createState() => _FormSectionChildWidgetState();
}

class _FormSectionChildWidgetState extends State<FormSectionChildWidget> {
  late FormSectionChildModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FormSectionChildModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          wrapWithModel(
            model: _model.categoryChipModel1,
            updateCallback: () => safeSetState(() {}),
            child: CategoryChipWidget(
              icon: Icon(
                Icons.sports_basketball_rounded,
                color: FlutterFlowTheme.of(context).onPrimary,
                size: 18.0,
              ),
              label: 'Basketball',
              active: true,
            ),
          ),
          wrapWithModel(
            model: _model.categoryChipModel2,
            updateCallback: () => safeSetState(() {}),
            child: CategoryChipWidget(
              icon: Icon(
                Icons.sports_soccer_rounded,
                color: FlutterFlowTheme.of(context).onPrimary,
                size: 18.0,
              ),
              label: 'Soccer',
              active: true,
            ),
          ),
          wrapWithModel(
            model: _model.categoryChipModel3,
            updateCallback: () => safeSetState(() {}),
            child: CategoryChipWidget(
              icon: Icon(
                Icons.sports_tennis_rounded,
                color: FlutterFlowTheme.of(context).onPrimary,
                size: 18.0,
              ),
              label: 'Tennis',
              active: true,
            ),
          ),
          wrapWithModel(
            model: _model.categoryChipModel4,
            updateCallback: () => safeSetState(() {}),
            child: CategoryChipWidget(
              icon: Icon(
                Icons.sports_tennis_rounded,
                color: FlutterFlowTheme.of(context).onPrimary,
                size: 18.0,
              ),
              label: 'Padel',
              active: true,
            ),
          ),
        ].divide(SizedBox(width: 16.0)),
      ),
    );
  }
}

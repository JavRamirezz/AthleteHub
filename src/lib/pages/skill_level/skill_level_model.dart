import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/radio/radio_widget.dart';
import 'dart:ui';
import 'skill_level_widget.dart' show SkillLevelWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SkillLevelModel extends FlutterFlowModel<SkillLevelWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Radio.
  late RadioModel radioModel;

  @override
  void initState(BuildContext context) {
    radioModel = createModel(context, () => RadioModel());
  }

  @override
  void dispose() {
    radioModel.dispose();
  }
}

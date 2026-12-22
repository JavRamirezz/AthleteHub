import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/skill_chip/skill_chip_widget.dart';
import 'dart:ui';
import 'form_section_child3_widget.dart' show FormSectionChild3Widget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FormSectionChild3Model extends FlutterFlowModel<FormSectionChild3Widget> {
  ///  State fields for stateful widgets in this component.

  // Model for SkillChip.
  late SkillChipModel skillChipModel1;
  // Model for SkillChip.
  late SkillChipModel skillChipModel2;
  // Model for SkillChip.
  late SkillChipModel skillChipModel3;
  // Model for SkillChip.
  late SkillChipModel skillChipModel4;

  @override
  void initState(BuildContext context) {
    skillChipModel1 = createModel(context, () => SkillChipModel());
    skillChipModel2 = createModel(context, () => SkillChipModel());
    skillChipModel3 = createModel(context, () => SkillChipModel());
    skillChipModel4 = createModel(context, () => SkillChipModel());
  }

  @override
  void dispose() {
    skillChipModel1.dispose();
    skillChipModel2.dispose();
    skillChipModel3.dispose();
    skillChipModel4.dispose();
  }
}

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/settings_row2/settings_row2_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'settings_group_child4_widget.dart' show SettingsGroupChild4Widget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SettingsGroupChild4Model
    extends FlutterFlowModel<SettingsGroupChild4Widget> {
  ///  State fields for stateful widgets in this component.

  // Model for SettingsRow2 component.
  late SettingsRow2Model settingsRow2Model1;
  // Model for SettingsRow2 component.
  late SettingsRow2Model settingsRow2Model2;
  // Model for SettingsRow2 component.
  late SettingsRow2Model settingsRow2Model3;

  @override
  void initState(BuildContext context) {
    settingsRow2Model1 = createModel(context, () => SettingsRow2Model());
    settingsRow2Model2 = createModel(context, () => SettingsRow2Model());
    settingsRow2Model3 = createModel(context, () => SettingsRow2Model());
  }

  @override
  void dispose() {
    settingsRow2Model1.dispose();
    settingsRow2Model2.dispose();
    settingsRow2Model3.dispose();
  }
}

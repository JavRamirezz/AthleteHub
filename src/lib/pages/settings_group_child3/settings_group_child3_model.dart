import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/settings_row2/settings_row2_widget.dart';
import '/pages/settings_row_switch/settings_row_switch_widget.dart';
import 'dart:ui';
import 'settings_group_child3_widget.dart' show SettingsGroupChild3Widget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SettingsGroupChild3Model
    extends FlutterFlowModel<SettingsGroupChild3Widget> {
  ///  State fields for stateful widgets in this component.

  // Model for SettingsRow2 component.
  late SettingsRow2Model settingsRow2Model;
  // Model for SettingsRowSwitch component.
  late SettingsRowSwitchModel settingsRowSwitchModel;

  @override
  void initState(BuildContext context) {
    settingsRow2Model = createModel(context, () => SettingsRow2Model());
    settingsRowSwitchModel =
        createModel(context, () => SettingsRowSwitchModel());
  }

  @override
  void dispose() {
    settingsRow2Model.dispose();
    settingsRowSwitchModel.dispose();
  }
}

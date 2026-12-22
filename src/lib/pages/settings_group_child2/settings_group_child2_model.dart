import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/settings_row_switch/settings_row_switch_widget.dart';
import 'dart:ui';
import 'settings_group_child2_widget.dart' show SettingsGroupChild2Widget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SettingsGroupChild2Model
    extends FlutterFlowModel<SettingsGroupChild2Widget> {
  ///  State fields for stateful widgets in this component.

  // Model for SettingsRowSwitch component.
  late SettingsRowSwitchModel settingsRowSwitchModel1;
  // Model for SettingsRowSwitch component.
  late SettingsRowSwitchModel settingsRowSwitchModel2;

  @override
  void initState(BuildContext context) {
    settingsRowSwitchModel1 =
        createModel(context, () => SettingsRowSwitchModel());
    settingsRowSwitchModel2 =
        createModel(context, () => SettingsRowSwitchModel());
  }

  @override
  void dispose() {
    settingsRowSwitchModel1.dispose();
    settingsRowSwitchModel2.dispose();
  }
}

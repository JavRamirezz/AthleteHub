import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/button/button_widget.dart';
import '/pages/edit_profile/edit_profile_widget.dart';
import '/pages/settings_group/settings_group_widget.dart';
import '/pages/settings_group_child/settings_group_child_widget.dart';
import '/pages/settings_group_child2/settings_group_child2_widget.dart';
import '/pages/settings_group_child3/settings_group_child3_widget.dart';
import '/pages/settings_group_child4/settings_group_child4_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'settings_n_o_t_d_o_n_e_copy_widget.dart' show SettingsNOTDONECopyWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SettingsNOTDONECopyModel
    extends FlutterFlowModel<SettingsNOTDONECopyWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for SettingsGroup.
  late SettingsGroupModel settingsGroupModel1;
  // Model for SettingsGroup.
  late SettingsGroupModel settingsGroupModel2;
  // Model for SettingsGroup.
  late SettingsGroupModel settingsGroupModel3;
  // Model for SettingsGroupNOTDONE.
  late SettingsGroupModel settingsGroupNOTDONEModel;
  // Model for Button.
  late ButtonModel buttonModel;

  @override
  void initState(BuildContext context) {
    settingsGroupModel1 = createModel(context, () => SettingsGroupModel());
    settingsGroupModel2 = createModel(context, () => SettingsGroupModel());
    settingsGroupModel3 = createModel(context, () => SettingsGroupModel());
    settingsGroupNOTDONEModel =
        createModel(context, () => SettingsGroupModel());
    buttonModel = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    settingsGroupModel1.dispose();
    settingsGroupModel2.dispose();
    settingsGroupModel3.dispose();
    settingsGroupNOTDONEModel.dispose();
    buttonModel.dispose();
  }
}

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_place_picker.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/place.dart';
import '/profile_setup/profile_setup_level_select/profile_setup_level_select_widget.dart';
import '/profile_setup/profile_setup_sports_select/profile_setup_sports_select_widget.dart';
import '/profile_setup/question_bar/question_bar_widget.dart';
import 'dart:io';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'profile_setup_widget.dart' show ProfileSetupWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfileSetupModel extends FlutterFlowModel<ProfileSetupWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ProfileSetupSportsSelect component.
  late ProfileSetupSportsSelectModel profileSetupSportsSelectModel1;
  // Model for ProfileSetupSportsSelect component.
  late ProfileSetupSportsSelectModel profileSetupSportsSelectModel2;
  // Model for ProfileSetupSportsSelect component.
  late ProfileSetupSportsSelectModel profileSetupSportsSelectModel3;
  // Model for ProfileSetupSportsSelect component.
  late ProfileSetupSportsSelectModel profileSetupSportsSelectModel4;
  // State field(s) for moreSports widget.
  List<String>? moreSportsValue;
  FormFieldController<List<String>>? moreSportsValueController;
  // Model for ProfileSetupLevelSelect component.
  late ProfileSetupLevelSelectModel profileSetupLevelSelectModel1;
  // Model for ProfileSetupLevelSelect component.
  late ProfileSetupLevelSelectModel profileSetupLevelSelectModel2;
  // Model for ProfileSetupLevelSelect component.
  late ProfileSetupLevelSelectModel profileSetupLevelSelectModel3;
  // State field(s) for PlacePicker widget.
  FFPlace placePickerValue = FFPlace();

  @override
  void initState(BuildContext context) {
    profileSetupSportsSelectModel1 =
        createModel(context, () => ProfileSetupSportsSelectModel());
    profileSetupSportsSelectModel2 =
        createModel(context, () => ProfileSetupSportsSelectModel());
    profileSetupSportsSelectModel3 =
        createModel(context, () => ProfileSetupSportsSelectModel());
    profileSetupSportsSelectModel4 =
        createModel(context, () => ProfileSetupSportsSelectModel());
    profileSetupLevelSelectModel1 =
        createModel(context, () => ProfileSetupLevelSelectModel());
    profileSetupLevelSelectModel2 =
        createModel(context, () => ProfileSetupLevelSelectModel());
    profileSetupLevelSelectModel3 =
        createModel(context, () => ProfileSetupLevelSelectModel());
  }

  @override
  void dispose() {
    profileSetupSportsSelectModel1.dispose();
    profileSetupSportsSelectModel2.dispose();
    profileSetupSportsSelectModel3.dispose();
    profileSetupSportsSelectModel4.dispose();
    profileSetupLevelSelectModel1.dispose();
    profileSetupLevelSelectModel2.dispose();
    profileSetupLevelSelectModel3.dispose();
  }
}

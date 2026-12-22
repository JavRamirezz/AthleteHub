import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'edit_profile_widget.dart' show EditProfileWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EditProfileModel extends FlutterFlowModel<EditProfileWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for editDisplayName widget.
  FocusNode? editDisplayNameFocusNode;
  TextEditingController? editDisplayNameTextController;
  String? Function(BuildContext, String?)?
      editDisplayNameTextControllerValidator;
  // State field(s) for editSport widget.
  FocusNode? editSportFocusNode;
  TextEditingController? editSportTextController;
  String? Function(BuildContext, String?)? editSportTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    editDisplayNameFocusNode?.dispose();
    editDisplayNameTextController?.dispose();

    editSportFocusNode?.dispose();
    editSportTextController?.dispose();
  }
}

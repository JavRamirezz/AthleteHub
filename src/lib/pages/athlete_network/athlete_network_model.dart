import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/athlete_card/athlete_card_widget.dart';
import '/pages/interest_chip/interest_chip_widget.dart';
import '/pages/text_field/text_field_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'athlete_network_widget.dart' show AthleteNetworkWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AthleteNetworkModel extends FlutterFlowModel<AthleteNetworkWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for TextField.
  late TextFieldModel textFieldModel;
  // Model for InterestChip.
  late InterestChipModel interestChipModel1;
  // Model for InterestChip.
  late InterestChipModel interestChipModel2;
  // Model for InterestChip.
  late InterestChipModel interestChipModel3;
  // Model for InterestChip.
  late InterestChipModel interestChipModel4;
  // Model for InterestChip.
  late InterestChipModel interestChipModel5;

  @override
  void initState(BuildContext context) {
    textFieldModel = createModel(context, () => TextFieldModel());
    interestChipModel1 = createModel(context, () => InterestChipModel());
    interestChipModel2 = createModel(context, () => InterestChipModel());
    interestChipModel3 = createModel(context, () => InterestChipModel());
    interestChipModel4 = createModel(context, () => InterestChipModel());
    interestChipModel5 = createModel(context, () => InterestChipModel());
  }

  @override
  void dispose() {
    textFieldModel.dispose();
    interestChipModel1.dispose();
    interestChipModel2.dispose();
    interestChipModel3.dispose();
    interestChipModel4.dispose();
    interestChipModel5.dispose();
  }
}

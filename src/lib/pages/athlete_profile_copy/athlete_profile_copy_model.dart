import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/event_card/event_card_widget.dart';
import '/pages/sport_badge/sport_badge_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'athlete_profile_copy_widget.dart' show AthleteProfileCopyWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AthleteProfileCopyModel
    extends FlutterFlowModel<AthleteProfileCopyWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for SportBadge.
  late SportBadgeModel sportBadgeModel1;
  // Model for SportBadge.
  late SportBadgeModel sportBadgeModel2;
  // Model for SportBadge.
  late SportBadgeModel sportBadgeModel3;
  // Model for SportBadge.
  late SportBadgeModel sportBadgeModel4;

  @override
  void initState(BuildContext context) {
    sportBadgeModel1 = createModel(context, () => SportBadgeModel());
    sportBadgeModel2 = createModel(context, () => SportBadgeModel());
    sportBadgeModel3 = createModel(context, () => SportBadgeModel());
    sportBadgeModel4 = createModel(context, () => SportBadgeModel());
  }

  @override
  void dispose() {
    sportBadgeModel1.dispose();
    sportBadgeModel2.dispose();
    sportBadgeModel3.dispose();
    sportBadgeModel4.dispose();
  }
}

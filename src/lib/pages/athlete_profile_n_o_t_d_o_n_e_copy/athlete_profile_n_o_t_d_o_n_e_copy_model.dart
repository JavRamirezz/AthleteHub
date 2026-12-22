import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_charts.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/activity_item/activity_item_widget.dart';
import '/pages/sport_badge/sport_badge_widget.dart';
import '/pages/stat_pill/stat_pill_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'athlete_profile_n_o_t_d_o_n_e_copy_widget.dart'
    show AthleteProfileNOTDONECopyWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AthleteProfileNOTDONECopyModel
    extends FlutterFlowModel<AthleteProfileNOTDONECopyWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for SportBadge.
  late SportBadgeModel sportBadgeModel1;
  // Model for SportBadge.
  late SportBadgeModel sportBadgeModel2;
  // Model for SportBadge.
  late SportBadgeModel sportBadgeModel3;
  // Model for SportBadge.
  late SportBadgeModel sportBadgeModel4;
  // Model for StatPill.
  late StatPillModel statPillModel1;
  // Model for StatPill.
  late StatPillModel statPillModel2;
  // Model for StatPill.
  late StatPillModel statPillModel3;
  // Model for ActivityItem.
  late ActivityItemModel activityItemModel1;
  // Model for ActivityItem.
  late ActivityItemModel activityItemModel2;
  // Model for ActivityItem.
  late ActivityItemModel activityItemModel3;

  @override
  void initState(BuildContext context) {
    sportBadgeModel1 = createModel(context, () => SportBadgeModel());
    sportBadgeModel2 = createModel(context, () => SportBadgeModel());
    sportBadgeModel3 = createModel(context, () => SportBadgeModel());
    sportBadgeModel4 = createModel(context, () => SportBadgeModel());
    statPillModel1 = createModel(context, () => StatPillModel());
    statPillModel2 = createModel(context, () => StatPillModel());
    statPillModel3 = createModel(context, () => StatPillModel());
    activityItemModel1 = createModel(context, () => ActivityItemModel());
    activityItemModel2 = createModel(context, () => ActivityItemModel());
    activityItemModel3 = createModel(context, () => ActivityItemModel());
  }

  @override
  void dispose() {
    sportBadgeModel1.dispose();
    sportBadgeModel2.dispose();
    sportBadgeModel3.dispose();
    sportBadgeModel4.dispose();
    statPillModel1.dispose();
    statPillModel2.dispose();
    statPillModel3.dispose();
    activityItemModel1.dispose();
    activityItemModel2.dispose();
    activityItemModel3.dispose();
  }
}

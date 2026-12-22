import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/date_tile/date_tile_widget.dart';
import '/pages/schedule_item/schedule_item_widget.dart';
import 'dart:ui';
import 'my_schedule_n_o_t_d_o_n_e_widget.dart' show MyScheduleNOTDONEWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MyScheduleNOTDONEModel extends FlutterFlowModel<MyScheduleNOTDONEWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for DateTile.
  late DateTileModel dateTileModel1;
  // Model for DateTile.
  late DateTileModel dateTileModel2;
  // Model for DateTile.
  late DateTileModel dateTileModel3;
  // Model for DateTile.
  late DateTileModel dateTileModel4;
  // Model for DateTile.
  late DateTileModel dateTileModel5;
  // Model for DateTile.
  late DateTileModel dateTileModel6;
  // Model for ScheduleItem.
  late ScheduleItemModel scheduleItemModel1;
  // Model for ScheduleItem.
  late ScheduleItemModel scheduleItemModel2;
  // Model for ScheduleItem.
  late ScheduleItemModel scheduleItemModel3;

  @override
  void initState(BuildContext context) {
    dateTileModel1 = createModel(context, () => DateTileModel());
    dateTileModel2 = createModel(context, () => DateTileModel());
    dateTileModel3 = createModel(context, () => DateTileModel());
    dateTileModel4 = createModel(context, () => DateTileModel());
    dateTileModel5 = createModel(context, () => DateTileModel());
    dateTileModel6 = createModel(context, () => DateTileModel());
    scheduleItemModel1 = createModel(context, () => ScheduleItemModel());
    scheduleItemModel2 = createModel(context, () => ScheduleItemModel());
    scheduleItemModel3 = createModel(context, () => ScheduleItemModel());
  }

  @override
  void dispose() {
    dateTileModel1.dispose();
    dateTileModel2.dispose();
    dateTileModel3.dispose();
    dateTileModel4.dispose();
    dateTileModel5.dispose();
    dateTileModel6.dispose();
    scheduleItemModel1.dispose();
    scheduleItemModel2.dispose();
    scheduleItemModel3.dispose();
  }
}

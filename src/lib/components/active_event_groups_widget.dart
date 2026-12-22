import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'active_event_groups_model.dart';
export 'active_event_groups_model.dart';

/// group chats
class ActiveEventGroupsWidget extends StatefulWidget {
  const ActiveEventGroupsWidget({super.key});

  @override
  State<ActiveEventGroupsWidget> createState() =>
      _ActiveEventGroupsWidgetState();
}

class _ActiveEventGroupsWidgetState extends State<ActiveEventGroupsWidget> {
  late ActiveEventGroupsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ActiveEventGroupsModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Container(
          width: 100.0,
          height: 100.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            shape: BoxShape.circle,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24.0),
            child: Image.network(
              'https://picsum.photos/seed/109/600',
              width: 100.0,
              height: 100.0,
              fit: BoxFit.fill,
            ),
          ),
        ),
        Text(
          'Hello World',
          maxLines: 1,
          style: FlutterFlowTheme.of(context).bodyLarge.override(
                font: GoogleFonts.urbanist(
                  fontWeight: FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                ),
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
              ),
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

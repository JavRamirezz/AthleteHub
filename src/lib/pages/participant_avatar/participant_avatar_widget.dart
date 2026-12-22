import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'participant_avatar_model.dart';
export 'participant_avatar_model.dart';

class ParticipantAvatarWidget extends StatefulWidget {
  const ParticipantAvatarWidget({
    super.key,
    String? initials,
    String? name,
    String? badge,
  })  : this.initials = initials ?? 'MW',
        this.name = name ?? 'Marcus',
        this.badge = badge ?? 'stars';

  final String initials;
  final String name;
  final String badge;

  @override
  State<ParticipantAvatarWidget> createState() =>
      _ParticipantAvatarWidgetState();
}

class _ParticipantAvatarWidgetState extends State<ParticipantAvatarWidget> {
  late ParticipantAvatarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ParticipantAvatarModel());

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
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 56.0,
          height: 56.0,
          child: Stack(
            alignment: AlignmentDirectional(-1.0, -1.0),
            children: [
              Container(
                width: 56.0,
                height: 56.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  shape: BoxShape.circle,
                ),
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Text(
                  valueOrDefault<String>(
                    widget!.initials,
                    'MW',
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: FlutterFlowTheme.of(context).labelMedium.override(
                        font: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontStyle: FlutterFlowTheme.of(context)
                              .labelMedium
                              .fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).primaryText,
                        fontSize: 21.28,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelMedium.fontStyle,
                        lineHeight: 1.3,
                      ),
                  overflow: TextOverflow.clip,
                ),
              ),
              if (valueOrDefault<bool>(
                valueOrDefault<String>(
                          widget!.badge,
                          'stars',
                        ) ==
                        'empty'
                    ? false
                    : true,
                true,
              ))
                Align(
                  alignment: AlignmentDirectional(1.0, 1.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).primary,
                      borderRadius: BorderRadius.circular(9999.0),
                      shape: BoxShape.rectangle,
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        width: 2.0,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(2.0),
                      child: Container(
                        child: Icon(
                          Icons.stars,
                          color: FlutterFlowTheme.of(context).onPrimary,
                          size: 12.0,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        Text(
          valueOrDefault<String>(
            widget!.name,
            'Marcus',
          ),
          maxLines: 1,
          style: FlutterFlowTheme.of(context).labelSmall.override(
                font: GoogleFonts.poppins(
                  fontWeight:
                      FlutterFlowTheme.of(context).labelSmall.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                ),
                color: FlutterFlowTheme.of(context).secondaryText,
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                lineHeight: 1.2,
              ),
          overflow: TextOverflow.ellipsis,
        ),
      ].divide(SizedBox(height: 4.0)),
    );
  }
}

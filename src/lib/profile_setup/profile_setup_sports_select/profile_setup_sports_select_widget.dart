import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_toggle_icon.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'profile_setup_sports_select_model.dart';
export 'profile_setup_sports_select_model.dart';

/// Button to add interested sports
class ProfileSetupSportsSelectWidget extends StatefulWidget {
  const ProfileSetupSportsSelectWidget({
    super.key,
    String? sportName,
    this.sportsIcon,
    this.sportsImage,
  }) : this.sportName = sportName ?? '[default sport]';

  /// enter name of sport
  final String sportName;

  /// select a sport icon
  final Widget? sportsIcon;

  /// select image of sport
  final String? sportsImage;

  @override
  State<ProfileSetupSportsSelectWidget> createState() =>
      _ProfileSetupSportsSelectWidgetState();
}

class _ProfileSetupSportsSelectWidgetState
    extends State<ProfileSetupSportsSelectWidget> {
  late ProfileSetupSportsSelectModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfileSetupSportsSelectModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        FFAppState().selectToggle = !(FFAppState().selectToggle ?? true);
        FFAppState().numSelections = FFAppState().numSelections + 1;
        _model.updatePage(() {});
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(),
        child: InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () async {
            FFAppState().selectToggle = true;
            FFAppState().numSelections = FFAppState().numSelections + 1;
            safeSetState(() {});
          },
          child: Stack(
            children: [
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    valueOrDefault<String>(widget!.sportsImage, ''),
                    width: double.infinity,
                    height: 200.0,
                    fit: BoxFit.cover,
                    alignment: Alignment(0.0, 0.0),
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment:
                    (FFMainAxisAlignment.spaceBetween).flutterValue,
                children: [
                  Align(
                    alignment: AlignmentDirectional(0.0, -1.0),
                    child: Padding(
                      padding: EdgeInsets.all(10.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment:
                            (FFCrossAxisAlignment.start).flutterValue,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Align(
                            alignment: AlignmentDirectional(0.0, -1.0),
                            child: valueOrDefault<Widget>(
                                widget!.sportsIcon, const SizedBox.shrink()),
                          ),
                          Align(
                            alignment: AlignmentDirectional(-1.0, -1.0),
                            child: Text(
                              widget!.sportName,
                              style: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelLarge
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelLarge
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ].divide(SizedBox(width: 5.0)),
                      ),
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional(1.0, 1.0),
                    child: Padding(
                      padding: EdgeInsets.all(12.0),
                      child: ToggleIcon(
                        onPressed: () async {
                          safeSetState(() => FFAppState().selectToggle =
                              !FFAppState().selectToggle);
                        },
                        value: FFAppState().selectToggle,
                        onIcon: Icon(
                          Icons.favorite,
                          color: FlutterFlowTheme.of(context).secondary,
                          size: 30.0,
                        ),
                        offIcon: Icon(
                          Icons.check_box_outline_blank,
                          color: Color(0x0064748B),
                          size: 30.0,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

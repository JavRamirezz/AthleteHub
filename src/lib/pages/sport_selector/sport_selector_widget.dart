import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'sport_selector_model.dart';
export 'sport_selector_model.dart';

class SportSelectorWidget extends StatefulWidget {
  const SportSelectorWidget({
    super.key,
    this.icon,
    String? label,
    String? imageDesc,
    bool? selected,
  })  : this.label = label ?? 'Basketball',
        this.imageDesc = imageDesc ??
            'https://dimg.dreamflow.cloud/v1/image/professional%20basketball%20player%20dunking%20in%20a%20dark%20arena',
        this.selected = selected ?? true;

  final Widget? icon;
  final String label;
  final String imageDesc;
  final bool selected;

  @override
  State<SportSelectorWidget> createState() => _SportSelectorWidgetState();
}

class _SportSelectorWidgetState extends State<SportSelectorWidget> {
  late SportSelectorModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SportSelectorModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.0),
      child: Container(
        height: 140.0,
        decoration: BoxDecoration(
          color: valueOrDefault<Color>(
            valueOrDefault<bool>(
              widget!.selected,
              true,
            )
                ? Colors.transparent
                : FlutterFlowTheme.of(context).secondaryBackground,
            Colors.transparent,
          ),
          borderRadius: BorderRadius.circular(24.0),
          shape: BoxShape.rectangle,
          border: Border.all(
            color: valueOrDefault<Color>(
              valueOrDefault<bool>(
                widget!.selected,
                true,
              )
                  ? FlutterFlowTheme.of(context).primary
                  : FlutterFlowTheme.of(context).alternate,
              FlutterFlowTheme.of(context).primary,
            ),
            width: valueOrDefault<double>(
              valueOrDefault<bool>(
                widget!.selected,
                true,
              )
                  ? 2.0
                  : 1.0,
              2.0,
            ),
          ),
        ),
        child: Stack(
          alignment: AlignmentDirectional(-1.0, -1.0),
          children: [
            CachedNetworkImage(
              fadeInDuration: Duration(milliseconds: 0),
              fadeOutDuration: Duration(milliseconds: 0),
              imageUrl: valueOrDefault<String>(
                widget!.imageDesc,
                'https://dimg.dreamflow.cloud/v1/image/professional%20basketball%20player%20dunking%20in%20a%20dark%20arena',
              ),
              fit: BoxFit.cover,
              alignment: Alignment(0.0, 0.0),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    FlutterFlowTheme.of(context).fullContrast80,
                    FlutterFlowTheme.of(context).fullContrast0
                  ],
                  stops: [0.0, 0.6],
                  begin: AlignmentDirectional(0.0, 1.0),
                  end: AlignmentDirectional(0, -1.0),
                ),
                shape: BoxShape.rectangle,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        alignment: AlignmentDirectional(0.0, 1.0),
                        child: valueOrDefault<Widget>(
                            widget!.icon, const SizedBox.shrink()),
                      ),
                      Text(
                        valueOrDefault<String>(
                          widget!.label,
                          'Basketball',
                        ),
                        style: FlutterFlowTheme.of(context).labelLarge.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontStyle,
                              ),
                              color: valueOrDefault<Color>(
                                valueOrDefault<bool>(
                                  widget!.selected,
                                  true,
                                )
                                    ? FlutterFlowTheme.of(context).onPrimary
                                    : FlutterFlowTheme.of(context).primaryText,
                                FlutterFlowTheme.of(context).onPrimary,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                              lineHeight: 1.3,
                            ),
                      ),
                    ].divide(SizedBox(width: 4.0)),
                  ),
                  if (valueOrDefault<bool>(
                    widget!.selected,
                    true,
                  ))
                    Container(
                      width: 24.0,
                      height: 4.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).tertiary,
                        borderRadius: BorderRadius.circular(9999.0),
                        shape: BoxShape.rectangle,
                      ),
                    ),
                ].divide(SizedBox(height: 4.0)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/settings_row/settings_row_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'settings_group_child_model.dart';
export 'settings_group_child_model.dart';

class SettingsGroupChildWidget extends StatefulWidget {
  const SettingsGroupChildWidget({super.key});

  @override
  State<SettingsGroupChildWidget> createState() =>
      _SettingsGroupChildWidgetState();
}

class _SettingsGroupChildWidgetState extends State<SettingsGroupChildWidget> {
  late SettingsGroupChildModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SettingsGroupChildModel());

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
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        wrapWithModel(
          model: _model.settingsRowModel1,
          updateCallback: () => safeSetState(() {}),
          child: SettingsRowWidget(
            icon: Icon(
              Icons.military_tech_rounded,
              color: FlutterFlowTheme.of(context).secondaryBackground,
              size: 20.0,
            ),
            label: 'Performance Stats',
            value: 'view',
            isLast: false,
          ),
        ),
        wrapWithModel(
          model: _model.settingsRowModel2,
          updateCallback: () => safeSetState(() {}),
          child: SettingsRowWidget(
            icon: Icon(
              Icons.shield_outlined,
              color: FlutterFlowTheme.of(context).secondaryBackground,
              size: 20.0,
            ),
            iconBg: FlutterFlowTheme.of(context).primary,
            label: 'Privacy & Security',
            value: 'edit',
            isLast: true,
          ),
        ),
        wrapWithModel(
          model: _model.settingsRowModel3,
          updateCallback: () => safeSetState(() {}),
          child: SettingsRowWidget(
            icon: Icon(
              Icons.sports_rounded,
              color: FlutterFlowTheme.of(context).secondaryBackground,
              size: 20.0,
            ),
            iconBg: FlutterFlowTheme.of(context).primary,
            label: 'Sport Preferences',
            value: 'edit',
            isLast: false,
          ),
        ),
      ],
    );
  }
}

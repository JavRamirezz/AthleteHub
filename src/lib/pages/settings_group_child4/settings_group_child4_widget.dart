import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/settings_row2/settings_row2_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'settings_group_child4_model.dart';
export 'settings_group_child4_model.dart';

class SettingsGroupChild4Widget extends StatefulWidget {
  const SettingsGroupChild4Widget({super.key});

  @override
  State<SettingsGroupChild4Widget> createState() =>
      _SettingsGroupChild4WidgetState();
}

class _SettingsGroupChild4WidgetState extends State<SettingsGroupChild4Widget> {
  late SettingsGroupChild4Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SettingsGroupChild4Model());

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
        Expanded(
          child: wrapWithModel(
            model: _model.settingsRow2Model1,
            updateCallback: () => safeSetState(() {}),
            child: SettingsRow2Widget(
              label: 'Help Center',
              value: '',
              isLast: false,
            ),
          ),
        ),
        Expanded(
          child: wrapWithModel(
            model: _model.settingsRow2Model2,
            updateCallback: () => safeSetState(() {}),
            child: SettingsRow2Widget(
              label: 'Terms of Service',
              value: '',
              isLast: false,
            ),
          ),
        ),
        Expanded(
          child: InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              context.pushNamed(PrivacyPolicyWidget.routeName);
            },
            child: wrapWithModel(
              model: _model.settingsRow2Model3,
              updateCallback: () => safeSetState(() {}),
              child: SettingsRow2Widget(
                label: 'Privacy Policy',
                value: '',
                isLast: false,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

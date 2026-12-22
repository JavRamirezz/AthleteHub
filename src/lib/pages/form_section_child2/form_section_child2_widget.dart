import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/text_field/text_field_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'form_section_child2_model.dart';
export 'form_section_child2_model.dart';

class FormSectionChild2Widget extends StatefulWidget {
  const FormSectionChild2Widget({super.key});

  @override
  State<FormSectionChild2Widget> createState() =>
      _FormSectionChild2WidgetState();
}

class _FormSectionChild2WidgetState extends State<FormSectionChild2Widget> {
  late FormSectionChild2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FormSectionChild2Model());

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
        wrapWithModel(
          model: _model.textFieldModel1,
          updateCallback: () => safeSetState(() {}),
          child: TextFieldWidget(
            label: false,
            helper: false,
            leadingIcon: false,
            leadingIconPresent: false,
            trailingIcon: false,
            trailingIconPresent: false,
            hint: 'e.g. Saturday Morning Scrimmage',
            value: '',
            onChange: '',
            onSubmit: '',
            variant: 'outlined',
            error: false,
          ),
        ),
        wrapWithModel(
          model: _model.textFieldModel2,
          updateCallback: () => safeSetState(() {}),
          child: TextFieldWidget(
            label: false,
            helper: false,
            leadingIcon: false,
            leadingIconPresent: true,
            trailingIcon: false,
            trailingIconPresent: false,
            hint: 'Search park or court name',
            value: '',
            onChange: '',
            onSubmit: '',
            variant: 'outlined',
            error: false,
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 1,
              child: wrapWithModel(
                model: _model.textFieldModel3,
                updateCallback: () => safeSetState(() {}),
                child: TextFieldWidget(
                  label: false,
                  helper: false,
                  leadingIcon: false,
                  leadingIconPresent: true,
                  trailingIcon: false,
                  trailingIconPresent: false,
                  hint: 'Select Date',
                  value: '',
                  onChange: '',
                  onSubmit: '',
                  variant: 'outlined',
                  error: false,
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: wrapWithModel(
                model: _model.textFieldModel4,
                updateCallback: () => safeSetState(() {}),
                child: TextFieldWidget(
                  label: false,
                  helper: false,
                  leadingIcon: false,
                  leadingIconPresent: true,
                  trailingIcon: false,
                  trailingIconPresent: false,
                  hint: '00:00 AM',
                  value: '',
                  onChange: '',
                  onSubmit: '',
                  variant: 'outlined',
                  error: false,
                ),
              ),
            ),
          ].divide(SizedBox(width: 16.0)),
        ),
      ].divide(SizedBox(height: 16.0)),
    );
  }
}

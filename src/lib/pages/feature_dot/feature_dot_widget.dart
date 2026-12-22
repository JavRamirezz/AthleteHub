import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'feature_dot_model.dart';
export 'feature_dot_model.dart';

class FeatureDotWidget extends StatefulWidget {
  const FeatureDotWidget({
    super.key,
    bool? active,
  }) : this.active = active ?? true;

  final bool active;

  @override
  State<FeatureDotWidget> createState() => _FeatureDotWidgetState();
}

class _FeatureDotWidgetState extends State<FeatureDotWidget> {
  late FeatureDotModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FeatureDotModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: valueOrDefault<double>(
        valueOrDefault<bool>(
          widget!.active,
          true,
        )
            ? 1.0
            : 0.5,
        1.0,
      ),
      child: Container(
        width: valueOrDefault<double>(
          valueOrDefault<bool>(
            widget!.active,
            true,
          )
              ? 24.0
              : 8.0,
          24.0,
        ),
        height: 8.0,
        decoration: BoxDecoration(
          color: valueOrDefault<Color>(
            valueOrDefault<bool>(
              widget!.active,
              true,
            )
                ? FlutterFlowTheme.of(context).primary
                : FlutterFlowTheme.of(context).surfaceVariant,
            FlutterFlowTheme.of(context).primary,
          ),
          borderRadius: BorderRadius.circular(9999.0),
          shape: BoxShape.rectangle,
        ),
      ),
    );
  }
}

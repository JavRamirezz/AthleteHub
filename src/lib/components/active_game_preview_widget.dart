import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'active_game_preview_model.dart';
export 'active_game_preview_model.dart';

class ActiveGamePreviewWidget extends StatefulWidget {
  const ActiveGamePreviewWidget({super.key});

  @override
  State<ActiveGamePreviewWidget> createState() =>
      _ActiveGamePreviewWidgetState();
}

class _ActiveGamePreviewWidgetState extends State<ActiveGamePreviewWidget> {
  late ActiveGamePreviewModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ActiveGamePreviewModel());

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
      borderRadius: BorderRadius.circular(32.0),
      child: Container(
        width: 64.0,
        height: 64.0,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32.0),
          shape: BoxShape.rectangle,
          border: Border.all(
            color: FlutterFlowTheme.of(context).primary,
            width: 2.0,
          ),
        ),
        child: CachedNetworkImage(
          fadeInDuration: Duration(milliseconds: 0),
          fadeOutDuration: Duration(milliseconds: 0),
          imageUrl:
              'https://dimg.dreamflow.cloud/v1/image/basketball%20team%20huddle',
          fit: BoxFit.cover,
          alignment: Alignment(0.0, 0.0),
        ),
      ),
    );
  }
}

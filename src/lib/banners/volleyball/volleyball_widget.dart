import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'volleyball_model.dart';
export 'volleyball_model.dart';

class VolleyballWidget extends StatefulWidget {
  const VolleyballWidget({super.key});

  @override
  State<VolleyballWidget> createState() => _VolleyballWidgetState();
}

class _VolleyballWidgetState extends State<VolleyballWidget> {
  late VolleyballModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => VolleyballModel());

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
      borderRadius: BorderRadius.circular(8.0),
      child: Image.asset(
        'assets/images/volleyball.jpg',
        width: 1600.0,
        height: 500.0,
        fit: BoxFit.cover,
      ),
    );
  }
}

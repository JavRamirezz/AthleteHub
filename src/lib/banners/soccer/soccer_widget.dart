import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'soccer_model.dart';
export 'soccer_model.dart';

class SoccerWidget extends StatefulWidget {
  const SoccerWidget({super.key});

  @override
  State<SoccerWidget> createState() => _SoccerWidgetState();
}

class _SoccerWidgetState extends State<SoccerWidget> {
  late SoccerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SoccerModel());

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
        'assets/images/soccer.jpg',
        width: 1600.0,
        height: 500.0,
        fit: BoxFit.cover,
      ),
    );
  }
}

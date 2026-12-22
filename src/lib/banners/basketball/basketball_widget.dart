import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'basketball_model.dart';
export 'basketball_model.dart';

class BasketballWidget extends StatefulWidget {
  const BasketballWidget({super.key});

  @override
  State<BasketballWidget> createState() => _BasketballWidgetState();
}

class _BasketballWidgetState extends State<BasketballWidget> {
  late BasketballModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BasketballModel());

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
        'assets/images/basketball.png',
        width: 1600.0,
        height: 500.0,
        fit: BoxFit.cover,
      ),
    );
  }
}

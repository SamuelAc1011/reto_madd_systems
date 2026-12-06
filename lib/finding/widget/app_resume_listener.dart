import 'dart:async';

import 'package:flutter/widgets.dart';

/// Avisa cuando la app vuelve a primer plano.
///
/// El cubit no puede escuchar el ciclo de vida porque no depende de Flutter.
class AppResumeListener extends StatefulWidget {
  /// Escucha [onResume] mientras [child] está montado.
  const AppResumeListener({
    required this.onResume,
    required this.child,
    super.key,
  });

  /// Se llama al volver de ajustes o de otra app.
  final Future<void> Function() onResume;

  /// Contenido que permanece visible.
  final Widget child;

  @override
  State<AppResumeListener> createState() => _AppResumeListenerState();
}

class _AppResumeListenerState extends State<AppResumeListener> {
  late final AppLifecycleListener _listener;

  @override
  void initState() {
    super.initState();
    _listener = AppLifecycleListener(
      onResume: () => unawaited(widget.onResume()),
    );
  }

  @override
  void dispose() {
    _listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

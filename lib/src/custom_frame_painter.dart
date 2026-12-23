/// @docImport 'package:flutter/widgets.dart';
library;

import 'package:flutter/foundation.dart' show nonVirtual;
import 'package:flutter/rendering.dart' show Canvas, CustomPainter, Size;

/// Reference frame time divider for 60 FPS target
const double kRefFrameTime = 1 / 60;

/// Adds a timed painting mechanism to a [CustomPainter], providing the
/// elapsed time since the last frame to the [paintFrame] method.
///
/// Use in conjunction with a [CustomPainter] and an [AnimationController] to drive frame updates.
///
/// Implementers should override [paintFrame] instead of [paint] to receive the delta time.
mixin CustomFramePainter on CustomPainter {
  int _lastFrameTime = DateTime.now().millisecondsSinceEpoch;

  @override
  @nonVirtual
  /// Wraps [paintFrame] to provide the delta time since the last frame.
  void paint(Canvas canvas, Size size) {
    final now = DateTime.now().millisecondsSinceEpoch;
    final frameTime = (now - _lastFrameTime) / 1000;
    _lastFrameTime = now;

    paintFrame(canvas, size, frameTime);
  }

  /// Called every frame with the elapsed time since the last frame.
  /// [deltaTime] is the time elapsed since the last frame, in seconds.
  /// Override this instead of [paint]
  void paintFrame(Canvas canvas, Size size, double deltaTime);
}

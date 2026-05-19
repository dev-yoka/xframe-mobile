import 'package:flutter/foundation.dart';
import 'package:xframe_mobile/config/env.dart';

/// UI prototype mode: mock data, simulated streaming, no live APIs.
///
/// Debug builds only. Enable with:
/// `flutter run --dart-define=PROTOTYPE_MODE=true`
class PrototypeConfig {
  PrototypeConfig._();

  static bool get isEnabled => kDebugMode && Env.prototypeMode;
}

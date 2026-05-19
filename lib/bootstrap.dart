import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'package:xframe_mobile/router/app_router.dart';
import 'package:xframe_mobile/ui/theme.dart';

/// Top-level logger. Replace with a structured/remote sink in Phase 9 (Sentry).
final log = Logger(
  printer: PrettyPrinter(methodCount: 0, colors: false, printEmojis: false),
);

/// Run before [runApp]. Add async startup work here (env load, hive, etc.).
Future<void> bootstrap() async {
  // Lock to portrait for v1. Landscape support is a separate ticket.
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
}

/// Root widget. Uses [CupertinoApp] — see docs/design-system.md for why.
class XframeApp extends ConsumerWidget {
  const XframeApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brightness = MediaQuery.platformBrightnessOf(context);
    final router = ref.watch(appRouterProvider);
    return CupertinoApp.router(
      title: 'xFRAME',
      debugShowCheckedModeBanner: false,
      theme: brightness == Brightness.dark ? xfDarkTheme : xfLightTheme,
      routerConfig: router,
    );
  }
}

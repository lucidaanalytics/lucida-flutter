import 'package:flutter/services.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';

import 'web_channel.dart';

/// Web registrar (pubspec `web: pluginClass: LucidaFlutterWeb`): answers the native channel so the Dart core runs
/// unchanged in the browser.
class LucidaFlutterWeb {
  static void registerWith(Registrar registrar) =>
      MethodChannel('lucida_flutter/install', const StandardMethodCodec(), registrar)
          .setMethodCallHandler(webInstallHandler);
}

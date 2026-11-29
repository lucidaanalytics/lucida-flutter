import 'package:flutter/services.dart';

/// The web side of `lucida_flutter/install`: there is no app store install on web, so `installInfo` answers null
/// (no attribution props) and anything else is unimplemented. Kept apart from `web_plugin.dart` so the VM tests can
/// load it.
Future<dynamic> webInstallHandler(MethodCall call) async {
  if (call.method == 'installInfo') return null;
  throw MissingPluginException('lucida_flutter: ${call.method} is not available on web');
}

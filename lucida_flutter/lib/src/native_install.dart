import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:lucida_core/lucida_core.dart';

import 'client_http.dart';

const _channel = MethodChannel('lucida_flutter/install');

/// Install attribution for `Lucida(..., installSource: nativeInstallSource())`: Play Install Referrer on Android,
/// AdServices token on iOS and macOS (resolved over [http], default [ClientHttp] with a 10 s timeout). On web
/// ([web], default `kIsWeb`), without the native plugin or on any failure it degrades to no extra props.
InstallSource nativeInstallSource({HttpPort? http, bool web = kIsWeb}) {
  if (web) return () async => <String, dynamic>{};
  return installSourceFrom(
    () => _channel.invokeMapMethod<dynamic, dynamic>('installInfo'),
    http ?? ClientHttp(timeout: const Duration(seconds: 10)),
  );
}

/// The Flutter entry point: a [Lucida] whose first-open `$app_installed` carries Play Install Referrer / AdServices
/// attribution by default. `installAttribution: false` opts out; `installSource` overrides the native source.
Lucida createLucida(CoreConfig config,
        {required String appVersion,
        String? appBuild,
        List<Map<String, dynamic>> flagDefinitions = const [],
        Map<String, dynamic> deviceProperties = const {},
        GuidesConfig? guides,
        FlagOptions flagOptions = const FlagOptions(),
        AutocaptureConfig autocaptureConfig = const AutocaptureConfig(),
        bool installAttribution = true,
        InstallSource? installSource}) =>
    Lucida(config,
        appVersion: appVersion,
        appBuild: appBuild,
        flagDefinitions: flagDefinitions,
        deviceProperties: deviceProperties,
        guides: guides,
        flagOptions: flagOptions,
        autocaptureConfig: autocaptureConfig,
        installSource: installAttribution ? (installSource ?? nativeInstallSource()) : null);

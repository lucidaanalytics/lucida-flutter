import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lucida_core/lucida_core.dart';
import 'package:lucida_flutter/lucida_flutter.dart';
import 'package:lucida_flutter/src/web_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('web registrar answers installInfo with no attribution and rejects other calls (LC-DX-3)', () async {
    expect(await webInstallHandler(const MethodCall('installInfo')), isNull);
    await expectLater(webInstallHandler(const MethodCall('other')), throwsA(isA<MissingPluginException>()));
  });

  test('nativeInstallSource on web never touches the channel or the network', () async {
    final net = _FailHttp();
    expect(await nativeInstallSource(http: net, web: true)(), isEmpty);
    expect(net.calls, 0);
  });

  test('FlutterScreenshots is native only: null on web', () async {
    expect(await FlutterScreenshots(web: true).capture(const ScreenshotMaskPlan([], [], [])), isNull);
  });

  test('ClientHttp sends method, headers and body; failures become status 0', () async {
    late http.Request seen;
    final ok = ClientHttp(client: MockClient((r) async {
      seen = r;
      return http.Response('{"ok":true}', 200);
    }));
    final res = await ok.send('POST', 'https://x.test/v1/batch', body: '{"a":1}', headers: {'X-Key': 'k'});
    expect([res.status, res.body], [200, '{"ok":true}']);
    expect([seen.method, seen.url.path, seen.headers['X-Key'], seen.body], ['POST', '/v1/batch', 'k', '{"a":1}']);
    final down = ClientHttp(client: MockClient((_) async => throw Exception('offline')));
    expect((await down.send('GET', 'https://x.test/')).status, 0);
  });
}

class _FailHttp implements HttpPort {
  var calls = 0;
  @override
  Future<HttpResult> send(String method, String url,
      {String? body, Map<String, String> headers = const {}, bool gzip = false}) async {
    calls++;
    return const HttpResult(500);
  }
}

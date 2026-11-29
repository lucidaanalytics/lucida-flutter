import 'dart:async';

import 'package:http/http.dart' as http;
import 'package:lucida_core/lucida_core.dart';

/// [HttpPort] over `package:http`: works on every Flutter platform, web included (where `IoHttp` cannot load).
/// Network errors and timeouts become status 0, like `IoHttp`.
// shortcut: `gzip` is ignored (bodies go uncompressed; browsers cannot gzip a request body cheaply), add a codec if
// payload size on web matters.
class ClientHttp implements HttpPort {
  ClientHttp({http.Client? client, this.timeout = const Duration(seconds: 15)}) : _client = client ?? http.Client();
  final http.Client _client;
  final Duration timeout;

  @override
  Future<HttpResult> send(String method, String url,
      {String? body, Map<String, String> headers = const {}, bool gzip = false}) async {
    try {
      final req = http.Request(method, Uri.parse(url))..headers.addAll(headers);
      if (body != null) req.body = body;
      final res = await http.Response.fromStream(await _client.send(req).timeout(timeout)).timeout(timeout);
      return HttpResult(res.statusCode, res.body);
    } catch (_) {
      return const HttpResult(0);
    }
  }
}

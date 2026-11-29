# lucida_flutter

Flutter bindings for the [Lucida](https://lucidace.com) SDK over [`lucida_core`](https://pub.dev/packages/lucida_core): `LucidaProvider` (app lifecycle), `LucidaScreenObserver` (screen views), `PrefsStore` (SharedPreferences), install attribution on Android, iOS and macOS, the replay widget tree and screenshot boundary, and guide dialogs.

```dart
final lucida = createLucida(
  CoreConfig(apiKey: 'lc_pk_...', apiHost: 'https://capture.lucidace.com', http: IoHttp(),
      store: PrefsStore(await SharedPreferences.getInstance()), libName: 'lucida-flutter', libVersion: '0.1.0'),
  appVersion: '1.2.3',
);
await lucida.start();
runApp(LucidaProvider(client: lucida, child: MaterialApp(navigatorObservers: [LucidaScreenObserver(lucida)])));
```

Platforms: Android, iOS, macOS and web. On web use `http: ClientHttp()` (exported here, over `package:http`) instead of
`IoHttp`; install attribution and screenshot replay are native only and switch off there (replay records the widget-tree
wireframe), while touch and screen autocapture keep working. `ClientHttp` works on every platform.

Docs: <https://lucidace.com/help>. Source: <https://github.com/lucidaanalytics/lucida-flutter>. License: Apache-2.0.

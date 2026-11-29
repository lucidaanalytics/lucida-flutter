#if os(iOS)
import Flutter
#else
import FlutterMacOS
#endif
import Foundation
#if canImport(AdServices)
import AdServices
#endif

/// `installInfo` -> `{platform: "ios", token}` (AAAttribution token, iOS 14.3+ / macOS 11.1+; token is nil when
/// unavailable). macOS apps from the Mac App Store use the same Apple Ads attribution, so the platform stays "ios".
public class LucidaFlutterPlugin: NSObject, FlutterPlugin {
    public static func register(with registrar: FlutterPluginRegistrar) {
        #if os(iOS)
        let messenger = registrar.messenger()
        #else
        let messenger = registrar.messenger
        #endif
        let channel = FlutterMethodChannel(name: "lucida_flutter/install", binaryMessenger: messenger)
        registrar.addMethodCallDelegate(LucidaFlutterPlugin(), channel: channel)
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        guard call.method == "installInfo" else { return result(FlutterMethodNotImplemented) }
        DispatchQueue.global(qos: .utility).async {
            var token: String?
            #if canImport(AdServices)
            if #available(iOS 14.3, macOS 11.1, *) { token = try? AAAttribution.attributionToken() }
            #endif
            DispatchQueue.main.async { result(["platform": "ios", "token": token as Any]) }
        }
    }
}

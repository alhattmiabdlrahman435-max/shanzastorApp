import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    let result = super.application(application, didFinishLaunchingWithOptions: launchOptions)

    if let controller = window?.rootViewController as? FlutterViewController {
      let shareChannel = FlutterMethodChannel(name: "com.tstore/share",
                                                binaryMessenger: controller.binaryMessenger)
      shareChannel.setMethodCallHandler({
        [weak controller] (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
        if call.method == "share" {
          guard let args = call.arguments as? [String: Any],
                let text = args["text"] as? String else {
            result(FlutterError(code: "INVALID_ARGUMENTS", message: "Text is required", details: nil))
            return
          }
          let activityViewController = UIActivityViewController(activityItems: [text], applicationActivities: nil)
          if let popover = activityViewController.popoverPresentationController {
            popover.sourceView = controller?.view
            popover.sourceRect = CGRect(x: controller?.view.bounds.midX ?? 0, y: controller?.view.bounds.midY ?? 0, width: 0, height: 0)
            popover.permittedArrowDirections = []
          }
          controller?.present(activityViewController, animated: true, completion: nil)
          result(true)
        } else {
          result(FlutterMethodNotImplemented)
        }
      })
    }

    return result
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
  }
}

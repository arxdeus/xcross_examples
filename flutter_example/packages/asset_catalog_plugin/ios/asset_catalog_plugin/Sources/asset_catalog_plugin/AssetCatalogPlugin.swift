import Flutter
import UIKit

public class AssetCatalogPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "asset_catalog_plugin", binaryMessenger: registrar.messenger())
    registrar.addMethodCallDelegate(AssetCatalogPlugin(), channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard call.method == "hasBeaconImage" else { return result(FlutterMethodNotImplemented) }
    result(UIImage(named: "Beacon", in: .module, compatibleWith: nil) != nil)
  }
}

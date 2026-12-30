import 'package:flutter/services.dart';

const _channel = MethodChannel('asset_catalog_plugin');

/// Whether the plugin finds an image in its own compiled asset catalog.
Future<bool?> hasBeaconImage() => _channel.invokeMethod<bool>('hasBeaconImage');

import 'package:flutter/services.dart';

const _channel = MethodChannel('podspec_plugin');

/// The name compiled into the plugin through a macro in its podspec.
Future<String?> podspecPluginName() => _channel.invokeMethod<String>('name');

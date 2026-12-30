#import "PodspecPlugin.h"

@implementation PodspecPlugin

+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar> *)registrar {
  FlutterMethodChannel *channel =
      [FlutterMethodChannel methodChannelWithName:@"podspec_plugin"
                                  binaryMessenger:[registrar messenger]];
  [registrar addMethodCallDelegate:[[PodspecPlugin alloc] init] channel:channel];
}

- (void)handleMethodCall:(FlutterMethodCall *)call result:(FlutterResult)result {
  if ([call.method isEqualToString:@"name"]) {
    result(@PLUGIN_NAME);
  } else {
    result(FlutterMethodNotImplemented);
  }
}

@end

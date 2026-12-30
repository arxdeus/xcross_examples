import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// Firebase is linked and registered but not started: that needs a
// GoogleService-Info.plist, which this example does not ship.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var status = 'ready';
  try {
    await FlutterLocalNotificationsPlugin().initialize(
      settings: const InitializationSettings(
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
  } catch (error) {
    status = '$error';
  }
  runApp(
    MaterialApp(
      home: Scaffold(body: Center(child: Text('CocoaPods plugins: $status'))),
    ),
  );
}

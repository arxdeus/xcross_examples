import 'package:flutter/material.dart';
import 'package:podspec_plugin/podspec_plugin.dart';

void main() => runApp(const App());

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final _name = podspecPluginName();

  @override
  Widget build(BuildContext context) => MaterialApp(
    home: Scaffold(
      body: Center(
        child: FutureBuilder(
          future: _name,
          builder: (context, snapshot) =>
              Text('Plugin: ${snapshot.error ?? snapshot.data ?? 'loading'}'),
        ),
      ),
    ),
  );
}

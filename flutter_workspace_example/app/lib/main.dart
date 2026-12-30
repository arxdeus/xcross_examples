import 'package:asset_catalog_plugin/asset_catalog_plugin.dart';
import 'package:flutter/material.dart';
import 'package:podspec_plugin/podspec_plugin.dart';

void main() => runApp(const MaterialApp(home: HomePage()));

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _results = Future.wait([
    _describe('asset catalog in plugin', hasBeaconImage),
    _describe('podspec-only plugin', podspecPluginName),
  ]);

  static Future<String> _describe(
    String label,
    Future<Object?> Function() call,
  ) async {
    try {
      return '$label: ${await call()}';
    } catch (error) {
      return '$label failed: $error';
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: FutureBuilder(
        future: _results,
        builder: (context, snapshot) =>
            Text(snapshot.data?.join('\n') ?? 'loading'),
      ),
    ),
  );
}

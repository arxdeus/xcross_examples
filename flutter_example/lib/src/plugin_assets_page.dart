import 'package:asset_catalog_plugin/asset_catalog_plugin.dart';
import 'package:flutter/material.dart';

/// Shows whether a plugin finds an image in its own compiled asset catalog.
class PluginAssetsPage extends StatefulWidget {
  const PluginAssetsPage({super.key});

  @override
  State<PluginAssetsPage> createState() => _PluginAssetsPageState();
}

class _PluginAssetsPageState extends State<PluginAssetsPage> {
  final _hasImage = hasBeaconImage();

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Plugin assets')),
        body: Center(
          child: FutureBuilder(
            future: _hasImage,
            builder: (context, snapshot) => Text(
              snapshot.hasError
                  ? 'Failed: ${snapshot.error}'
                  : 'Image found: ${snapshot.data ?? 'loading'}',
            ),
          ),
        ),
      );
}

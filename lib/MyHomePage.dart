import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:volume_controller/volume_controller.dart';

import 'data/provider/brightness_provider/brightness_provider.dart';
import 'data/provider/volume_provider/volume_provider.dart';

class VolumeBrightnessScreen extends StatefulWidget {
  const VolumeBrightnessScreen({super.key});

  @override
  State<VolumeBrightnessScreen> createState() => _VolumeBrightnessScreenState();
}

class _VolumeBrightnessScreenState extends State<VolumeBrightnessScreen> {

  @override
  void initState() {
    super.initState();

    // Get initial volume
    VolumeController().getVolume().then((vol) {
      print("Initial Volume: $vol");
    });

    // Listen for hardware volume button changes
    VolumeController().listener((double volume) {
      print("🔊 System volume changed: $volume");
    });
  }

  @override
  void dispose() {
    VolumeController().removeListener();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {

    final volumeProvider = Provider.of<VolumeProvider>(context);
    final brightnessProvider = Provider.of<BrightnessProvider>(context);



    return Scaffold(
      appBar: AppBar(title: const Text("Volume & Brightness (Provider)")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            /// VOLUME SLIDER
            Text("Volume: ${(volumeProvider.volume * 100).round()}%"),
            Slider(
              min: 0,
              max: 1,
              value: volumeProvider.volume,
              onChanged: (val) {
                volumeProvider.setVolume(val);
              },
            ),
            const SizedBox(height: 30),

            /// BRIGHTNESS SLIDER
            Text("Brightness: ${(brightnessProvider.brightness * 100).round()}%"),
            Slider(
              min: 0,
              max: 1,
              value: brightnessProvider.brightness,
              onChanged: (val) {
                brightnessProvider.setBrightness(val);
              },
            ),
          ],
        ),
      ),
    );
  }
}

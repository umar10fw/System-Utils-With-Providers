import 'package:flutter/material.dart';
import 'package:volume_controller/volume_controller.dart';

class VolumeProvider extends ChangeNotifier {
  double _volume = 0.5;
  double get volume => _volume;

  VolumeProvider() {
    _initVolume();
  }

  void _initVolume() async {
    _volume = await VolumeController().getVolume();
    notifyListeners();

    // listen hardware changes
    VolumeController().listener((vol) {
      _volume = vol;
      notifyListeners();
    });
  }

  void setVolume(double value) {
    _volume = value;
    VolumeController().setVolume(value);
    notifyListeners();
  }

  @override
  void dispose() {
    VolumeController().removeListener();
    super.dispose();
  }
}

import 'package:flutter/material.dart';
import 'package:screen_brightness/screen_brightness.dart';
import 'package:permission_handler/permission_handler.dart';

class BrightnessProvider extends ChangeNotifier {
  double _brightness = 0.5;

  double get brightness => _brightness;

  BrightnessProvider() {
    _checkPermissionAndInit();
  }

  Future<void> _checkPermissionAndInit() async {
    // Check WRITE_SETTINGS permission
    if (await Permission.systemAlertWindow.isDenied) {
      // Open settings so user can allow
      await openAppSettings();
    }

    // Load current brightness
    _brightness = await ScreenBrightness().current;
    notifyListeners();
  }

  void setBrightness(double value) async {
    _brightness = value;

    try {
      await ScreenBrightness().setScreenBrightness(value);
    } catch (e) {
      debugPrint("⚠️ Brightness permission not granted: $e");
    }

    notifyListeners();
  }
}

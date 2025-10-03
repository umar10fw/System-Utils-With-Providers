import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:systemutilswithprovider/MyHomePage.dart';

import 'data/provider/brightness_provider/brightness_provider.dart';
import 'data/provider/volume_provider/volume_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => VolumeProvider()),
        ChangeNotifierProvider(create: (_) => BrightnessProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Provider Example',
      theme: ThemeData.light(),
      home: VolumeBrightnessScreen(),
    );
  }
}

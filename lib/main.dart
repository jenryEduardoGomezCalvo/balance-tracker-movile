import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'injection_container.dart';
import 'app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final injectionContainer = InjectionContainer();
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => SplitMXApp(injectionContainer: injectionContainer),
    ),
  );
}

import 'package:flutter/material.dart';
import 'package:water_tracker_app/watertrackerapp.dart';
import 'package:water_tracker_app/widget/AddWaterButtton.dart';
import 'package:water_tracker_app/widget/expensetracker.dart';
// import 'watertrackerapp.dart';
import 'package:device_preview/device_preview.dart';

void main() => runApp(
      DevicePreview(
        enabled: true,
        builder: (context) => MyApp(),
      ),
    );

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: Watertrackerapp(),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:ultra_mini_demo/yolo_asset_screen.dart';
// import 'package:ultra_mini_demo/yolo_detection_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ultra Mini Demo',
      debugShowCheckedModeBanner: false,
      home: const YoloAssetScreen(),
    );
  }
}

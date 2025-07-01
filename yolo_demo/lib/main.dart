// lib/main.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yolo_demo/controller/detection_controller.dart';
import 'package:yolo_demo/view/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(DetectionController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'YOLO Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

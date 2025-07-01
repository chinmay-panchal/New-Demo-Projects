import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yolo_demo/view/camera_screen.dart';
import 'package:yolo_demo/view/gallery_screen.dart'; // We’ll make this next

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("YOLO Demo Home")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.camera_alt),
              label: const Text("Camera Detection"),
              onPressed: () {
                Get.to(() => const CameraScreen());
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.image),
              label: const Text("Gallery (Image Detection)"),
              onPressed: () {
                Get.to(() => VideoDetectionScreen());
              },
            ),
          ],
        ),
      ),
    );
  }
}

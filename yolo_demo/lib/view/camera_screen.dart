import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yolo_demo/controller/detection_controller.dart';
import 'package:yolo_demo/utils/yolo_object_painter.dart';

class CameraScreen extends StatelessWidget {
  const CameraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DetectionController>();

    return Scaffold(
      appBar: AppBar(title: const Text("YOLOv8 Camera")),
      body: Obx(() {
        if (!controller.isCameraInitialized.value ||
            !controller.isModelLoaded.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final screenSize = MediaQuery.of(context).size;

        return Stack(
          children: [
            // 📷 Full-screen Camera Preview
            SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: controller.cameraController.value.previewSize!.height,
                  height: controller.cameraController.value.previewSize!.width,
                  child: CameraPreview(controller.cameraController),
                ),
              ),
            ),

            //  Bounding Boxes + FPS
            // GetBuilder<DetectionController>(
            //   builder: (_) {
            //     return Stack(
            //       children: controller.displayBoxesAroundRecognizedObjects(
            //         screenSize,
            //       ),
            //     );
            //   },
            // ),

            // Bounding Boxes with CustomPainter
            // Bounding Boxes with CustomPainter
            // Bounding Boxes with CustomPainter (overlay)
            Positioned.fill(
              child: GetBuilder<DetectionController>(
                builder: (_) {
                  if (controller.cameraImage == null) return const SizedBox();

                  return CustomPaint(
                    painter: YoloObjectPainter(
                      results: controller.yoloResults,
                      imageSize: Size(
                        controller.cameraImage!.width.toDouble(),
                        controller.cameraImage!.height.toDouble(),
                      ),
                      screenSize: screenSize,
                    ),
                  );
                },
              ),
            ),

            // ▶️ Start/Stop Button
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 30),
                child: Obx(
                  () => FloatingActionButton(
                    backgroundColor:
                        controller.isDetecting.value
                            ? Colors.red
                            : Colors.black,
                    onPressed: () {
                      controller.isDetecting.value
                          ? controller.stopDetection()
                          : controller.startDetection();
                    },
                    child: Icon(
                      controller.isDetecting.value
                          ? Icons.stop
                          : Icons.play_arrow,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

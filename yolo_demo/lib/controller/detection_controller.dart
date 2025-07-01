import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:camera/camera.dart';
import 'package:flutter_vision/flutter_vision.dart';

class DetectionController extends GetxController {
  late CameraController cameraController;
  late FlutterVision vision;

  var isCameraInitialized = false.obs;
  var isModelLoaded = false.obs;
  var isDetecting = false.obs;

  DateTime? _lastRun;
  DateTime lastSnackbarTime = DateTime.now();
  Duration snackbarCooldown = const Duration(milliseconds: 300);
  Set<String> lastSnackbarTags = {};

  List<Map<String, dynamic>> yoloResults = [];
  CameraImage? cameraImage;

  bool isBusy = false;

  @override
  void onInit() {
    super.onInit();
    initCamera();
  }

  Future<void> initCamera() async {
    final cameras = await availableCameras();
    cameraController = CameraController(
      cameras[0],
      ResolutionPreset.medium,
      enableAudio: false,
    );

    await cameraController.initialize();
    isCameraInitialized.value = true;

    await loadYoloModel();
  }

  Future<void> loadYoloModel() async {
    vision = FlutterVision();
    await vision.loadYoloModel(
      modelPath: 'assets/yolov8n.tflite',
      labels: 'assets/labels.txt',
      modelVersion: "yolov8",
      numThreads: 1,
      useGpu: true,
    );
    isModelLoaded.value = true;
  }

  Future<void> startDetection() async {
    if (cameraController.value.isStreamingImages) return;

    isDetecting.value = true;

    await cameraController.startImageStream((image) async {
      if (!isDetecting.value || isBusy) return;
      isBusy = true;

      final now = DateTime.now();
      if (_lastRun != null &&
          now.difference(_lastRun!) < const Duration(milliseconds: 500)) {
        isBusy = false;
        return;
      }
      _lastRun = now;

      try {
        print("🖼️ Camera image size: ${image.width} x ${image.height}");

        final result = await vision.yoloOnFrame(
          bytesList: image.planes.map((plane) => plane.bytes).toList(),
          imageHeight: image.height,
          imageWidth: image.width,
          iouThreshold: 0.4,
          confThreshold: 0.4,
          classThreshold: 0.5,
        );

        final filteredResult =
            result.where((item) {
              final box = item["box"];
              if (box[0] == box[2] || box[1] == box[3]) {
                print("⚠️ Discarding zero-size box: $box");
                return false;
              }
              return true;
            }).toList();

        cameraImage = image;
        yoloResults = filteredResult;
        update();

        for (var item in result) {
          final tag = item["tag"];
          final confidence = (item["box"][4] * 100);
          final tagStr = "$tag (${confidence.toStringAsFixed(1)}%)";
          final now = DateTime.now();

          print(
            "Detected: $tag with confidence: ${confidence.toStringAsFixed(2)}%",
          );

          if (!lastSnackbarTags.contains(tagStr) ||
              now.difference(lastSnackbarTime) > snackbarCooldown) {
            lastSnackbarTags.clear();
            lastSnackbarTags.add(tagStr);
            lastSnackbarTime = now;

            WidgetsBinding.instance.addPostFrameCallback((_) {
              ScaffoldMessenger.of(Get.context!).showSnackBar(
                SnackBar(
                  content: Text(
                    "$tag detected with ${confidence.toStringAsFixed(1)}% confidence",
                  ),
                  backgroundColor: Colors.black87,
                  duration: const Duration(milliseconds: 300),
                ),
              );
              print(" Snackbar shown for: $tag");
            });
          }
        }
      } catch (e) {
        print("⚠️ Detection error: $e");
      } finally {
        isBusy = false;
      }
    });
  }

  Future<void> stopDetection() async {
    isDetecting.value = false;
    await cameraController.stopImageStream();
    update(); // Notify UI
  }

  @override
  void onClose() {
    stopDetection();
    cameraController.dispose();
    vision.closeYoloModel();
    super.onClose();
  }

  List<Widget> displayBoxesAroundRecognizedObjects(Size screen) {
    if (yoloResults.isEmpty || cameraImage == null) return [];

    double factorX = screen.width / cameraImage!.height;
    double factorY = screen.height / cameraImage!.width;

    Color boxColor = const Color.fromARGB(255, 50, 233, 30);

    List<Widget> boxes =
        yoloResults.map((result) {
          double objectX = result["box"][0] * factorX;
          double objectY = result["box"][1] * factorY;
          double objectWidth = (result["box"][2] - result["box"][0]) * factorX;
          double objectHeight = (result["box"][3] - result["box"][1]) * factorY;

          String tag = result['tag'].toString();
          double confidence = result['box'][4] * 100;

          return Positioned(
            left: objectX,
            top: objectY,
            width: objectWidth,
            height: objectHeight,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.pink, width: 2),
              ),
              child: Text(
                "$tag ${confidence.toStringAsFixed(1)}%",
                style: TextStyle(
                  background: Paint()..color = boxColor,
                  color: Colors.deepPurple,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }).toList();

    if (_lastRun != null) {
      final fps =
          (1000 /
              (_lastRun != null
                  ? DateTime.now().difference(_lastRun!).inMilliseconds + 1
                  : 1));
      boxes.add(
        Positioned(
          top: 10,
          left: 10,
          child: Container(
            padding: const EdgeInsets.all(4),
            color: Colors.black87,
            child: Text(
              'FPS: ${fps.toStringAsFixed(1)}',
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
        ),
      );
    }

    return boxes;
  }
}

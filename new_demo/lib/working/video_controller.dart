import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter_vision/flutter_vision.dart';
import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

class VideoThumbnailController extends GetxController {
  final FlutterVision vision = FlutterVision();

  final List<Uint8List> thumbnails = [];
  final List<List<Map<String, dynamic>>> detectionResults = [];
  bool isLoading = false;

  static const int thumbnailWidth = 256;
  static const int thumbnailHeight = 144;
  static const int intervalMs = 500;

  @override
  void onInit() {
    super.onInit();
    vision.loadYoloModel(
      modelPath: 'assets/yolov8n.tflite',
      // modelPath: 'assets/model1.tflite',
      labels: 'assets/labels/labels.txt',
      modelVersion: "yolov8",
      numThreads: 1,
      useGpu: true,
    );
  }

  Future<void> pickVideoAndGenerateThumbnails() async {
    isLoading = true;
    thumbnails.clear();
    detectionResults.clear();
    update();

    final result = await FilePicker.platform.pickFiles(type: FileType.video);
    if (result?.files.single.path == null) {
      isLoading = false;
      update();
      return;
    }

    final String videoPath = result!.files.single.path!;
    final controller = VideoPlayerController.file(File(videoPath));
    await controller.initialize();
    final totalDuration = controller.value.duration.inMilliseconds;
    controller.dispose();

    for (int ms = 0; ms < totalDuration; ms += intervalMs) {
      final Uint8List? bytes = await VideoThumbnail.thumbnailData(
        video: videoPath,
        timeMs: ms,
        imageFormat: ImageFormat.PNG,
        quality: 100,
      );

      if (bytes != null) {
        try {
          final codec = await ui.instantiateImageCodec(bytes);
          final frame = await codec.getNextFrame();
          final imageWidth = frame.image.width;
          final imageHeight = frame.image.height;

          final results = await vision.yoloOnImage(
            bytesList: bytes,
            imageHeight: imageHeight,
            imageWidth: imageWidth,
            iouThreshold: 0.4,
            confThreshold: 0.4,
            classThreshold: 0.5,
          );

          thumbnails.add(bytes);
          detectionResults.add(results);
          print("[$ms ms] Detections: ${results.length}");
        } catch (e) {
          print("Error at $ms ms: $e");
        }
        update();
        await Future.delayed(Duration.zero);
      }
    }

    isLoading = false;
    update();
  }
}

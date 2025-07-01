import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_vision/flutter_vision.dart';
import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

class VideoThumbnailController extends GetxController {
  final FlutterVision vision = FlutterVision();

  List<Uint8List> thumbnails = [];
  List<List<Map<String, dynamic>>> detectionResults = [];
  bool isLoading = false;

  @override
  void onInit() {
    super.onInit();
    vision.loadYoloModel(
      modelPath: 'assets/yolov8n.tflite',
      labels: 'assets/labels.txt',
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
    if (result == null || result.files.single.path == null) {
      isLoading = false;
      update();
      return;
    }

    final String videoPath = result.files.single.path!;
    final controller = VideoPlayerController.file(File(videoPath));
    await controller.initialize();
    final totalDurationMs = controller.value.duration.inMilliseconds;
    controller.dispose();

    const int intervalMs = 500;

    for (int timeMs = 0; timeMs < totalDurationMs; timeMs += intervalMs) {
      final Uint8List? bytes = await VideoThumbnail.thumbnailData(
        video: videoPath,
        timeMs: timeMs,
        imageFormat: ImageFormat.PNG,
        quality: 100,
      );

      if (bytes != null) {
        final decodedImage = await decodeImageFromList(bytes);
        final originalWidth = decodedImage.width;
        final originalHeight = decodedImage.height;

        thumbnails.add(bytes);

        final results = await vision.yoloOnImage(
          bytesList: bytes,
          imageHeight: originalHeight,
          imageWidth: originalWidth,
          iouThreshold: 0.4,
          confThreshold: 0.4,
          classThreshold: 0.5,
        );

        detectionResults.add(results);
        update();
        await Future.delayed(Duration.zero);
      }
    }

    isLoading = false;
    update();
  }
}

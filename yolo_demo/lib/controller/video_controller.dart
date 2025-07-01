import 'dart:io';
import 'dart:typed_data';
import 'package:ffmpeg_kit_flutter/ffmpeg_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pytorch/pigeon.dart';
import 'package:get/get.dart';
import 'package:flutter_pytorch/flutter_pytorch.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class VideoController extends GetxController {
  late ModelObjectDetection objectModel;
  List<File> extractedFrames = [];
  Map<String, List<ResultObjectDetection?>> detections = {};
  bool isLoading = false;

  @override
  void onInit() {
    super.onInit();
    loadModel();
  }

  Future<void> loadModel() async {
    objectModel = await FlutterPytorch.loadObjectDetectionModel(
      "assets/models/yolov5s.torchscript",
      80,
      640,
      640,
      labelPath: "assets/labels/labels.txt",
    );
  }

  Future<void> pickVideoAndDetect() async {
    final picker = ImagePicker();
    final video = await picker.pickVideo(source: ImageSource.gallery);
    if (video == null) return;

    isLoading = true;
    update();

    await _extractFrames(video.path);
    await _detectObjectsOnFrames();

    isLoading = false;
    update();
  }

  Future<void> _extractFrames(String videoPath) async {
    final tempDir = await getTemporaryDirectory();
    final outputDir = Directory('${tempDir.path}/frames');
    if (outputDir.existsSync()) outputDir.deleteSync(recursive: true);
    await outputDir.create();

    // Extract 1 frame every second (1 FPS)
    final command = "-i $videoPath -vf fps=1 ${outputDir.path}/frame_%03d.png";

    await FFmpegKit.execute(command);

    // Get the list of extracted frames
    extractedFrames =
        outputDir
            .listSync()
            .where((f) => f.path.endsWith(".png"))
            .map((f) => File(f.path))
            .toList()
          ..sort((a, b) => a.path.compareTo(b.path));
  }

  Future<void> _detectObjectsOnFrames() async {
    detections.clear();
    for (final frame in extractedFrames) {
      final bytes = await frame.readAsBytes();
      final results = await objectModel.getImagePrediction(
        bytes,
        minimumScore: 0.3,
        IOUThershold: 0.5,
      );
      detections[frame.path] = results;

      if (results.isNotEmpty) {
        debugPrint("🟨 Detections in ${frame.path.split('/').last}:");
        for (var res in results) {
          if (res != null) {
            debugPrint("→ ${res.className} (${res.score.toStringAsFixed(2)})");
          }
        }
      }
    }
  }
}

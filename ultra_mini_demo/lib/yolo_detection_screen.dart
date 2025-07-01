import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:ultralytics_yolo/ultralytics_yolo.dart';
import 'package:permission_handler/permission_handler.dart';

class YOLODetectionScreen extends StatefulWidget {
  const YOLODetectionScreen({super.key});

  @override
  State<YOLODetectionScreen> createState() => _YOLODetectionScreenState();
}

class _YOLODetectionScreenState extends State<YOLODetectionScreen> {
  final _controller = YOLOViewController();
  String? _modelPath;
  bool _modelReady = false;

  @override
  void initState() {
    super.initState();
    _setupModel();
  }

  Future<void> _setupModel() async {
    await _requestPermissions();

    final dir = await getApplicationDocumentsDirectory();
    final modelFile = File('${dir.path}/yolo11n.tflite');

    if (!await modelFile.exists()) {
      debugPrint('Downloading model...');
      final url =
          'https://github.com/ultralytics/yolo-flutter-app/releases/download/v0.0.0/yolo11n.tflite';
      final response = await http.get(Uri.parse(url));
      await modelFile.writeAsBytes(response.bodyBytes);
      debugPrint('✅ Model downloaded to ${modelFile.path}');
    } else {
      debugPrint('📦 Model already exists at ${modelFile.path}');
    }

    setState(() {
      _modelPath = modelFile.path;
    });

    _controller.setThresholds(
      confidenceThreshold: 0.5,
      iouThreshold: 0.45,
      numItemsThreshold: 30,
    );
  }

  Future<void> _requestPermissions() async {
    await Permission.camera.request();
  }

  void _onResults(List<YOLOResult> results) {
    if (!_modelReady && results.isNotEmpty) {
      setState(() {
        _modelReady = true;
      });
      debugPrint('✅ Model loaded and detecting!');
    }

    for (final result in results) {
      debugPrint(
        '🔍 ${result.className} ${(result.confidence * 100).toStringAsFixed(1)}% @ ${result.boundingBox}',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
          _modelPath == null
              ? const Center(child: CircularProgressIndicator())
              : YOLOView(
                controller: _controller,
                modelPath: _modelPath!,
                task: YOLOTask.detect,
                onResult: _onResults,
              ),
    );
  }
}

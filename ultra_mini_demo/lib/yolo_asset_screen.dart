// import 'dart:io';
// import 'dart:math';

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:ultralytics_yolo/ultralytics_yolo.dart';
// import 'package:permission_handler/permission_handler.dart';

// class YoloAssetScreen extends StatefulWidget {
//   const YoloAssetScreen({super.key});

//   @override
//   State<YoloAssetScreen> createState() => _YoloAssetScreenScreenState();
// }

// class _YoloAssetScreenScreenState extends State<YoloAssetScreen> {
//   final _controller = YOLOViewController();
//   String? _modelPath;
//   bool _modelReady = false;
//   Offset? lastPosition;
//   double? lastZ;
//   DateTime? lastTimestamp;
//   DateTime? startTime;
//   bool _isRunning = false;
//   bool _isStopped = false;

//   double maxSpeedKmph = 0.0;
//   String speedText = '🏏 Speed: 0.00 km/h';
//   String maxSpeedText = '📈 Max: 0.00 km/h';

//   final List<double> recentSpeeds = [];

//   @override
//   void initState() {
//     super.initState();
//     _initialize();
//   }

//   Future<void> _initialize() async {
//     await _requestPermissions();

//     final byteData = await rootBundle.load('assets/models/best_int8.tflite');
//     final dir = await getApplicationDocumentsDirectory();
//     final file = File('${dir.path}/best_int8.tflite');
//     await file.writeAsBytes(byteData.buffer.asUint8List());

//     setState(() {
//       _modelPath = file.path;
//     });

//     _controller.setThresholds(
//       confidenceThreshold: 0.1,
//       iouThreshold: 0.45,
//       numItemsThreshold: 30,
//     );
//   }

//   Future<void> _requestPermissions() async {
//     final status = await Permission.camera.request();
//     if (!status.isGranted) {
//       debugPrint("Camera permission denied.");
//     }
//   }

//   void _toggleDetection() {
//     setState(() {
//       _isRunning = !_isRunning;
//       _isStopped = false;
//       startTime = _isRunning ? DateTime.now() : null;
//       lastTimestamp = null;
//       lastPosition = null;
//       lastZ = null;
//       maxSpeedKmph = 0.0;
//       recentSpeeds.clear();
//       speedText = '🏏 Speed: 0.00 km/h';
//       maxSpeedText = '📈 Max: 0.00 km/h';
//     });
//   }

//   void _onResults(List<YOLOResult> results) {
//     if (!_isRunning || _isStopped) return;

//     if (!_modelReady && results.isNotEmpty) {
//       setState(() {
//         _modelReady = true;
//       });
//       debugPrint('✅ Model loaded and ready!');
//     }

//     final ballResults =
//         results
//             .where((r) => r.className.toLowerCase().contains('ball'))
//             .toList();
//     if (ballResults.isEmpty) return;

//     final result = ballResults.first;
//     final box = result.boundingBox;
//     final center = Offset(box.left + box.width / 2, box.top + box.height / 2);
//     final bboxHeight = box.height;
//     final now = DateTime.now();

//     if (bboxHeight <= 0) return;

//     final estimatedPixelsPerMeter = bboxHeight / 0.065; // 6.5 cm tennis ball
//     final z = 5000 / bboxHeight;

//     if (startTime == null) {
//       startTime = now;
//       debugPrint('🟢 Timer started on ball detection');
//     }

//     if (now.difference(startTime!).inSeconds >= 3) {
//       debugPrint('⏳ Auto-stopped after 3 seconds');
//       setState(() {
//         _isStopped = true;
//         _isRunning = false;
//         startTime = null;
//         speedText = '🏏 Speed: 0.00 km/h';
//         maxSpeedText = '📈 Max: ${maxSpeedKmph.toStringAsFixed(2)} km/h';
//       });
//       return;
//     }

//     if (lastPosition != null && lastTimestamp != null && lastZ != null) {
//       final dx = center.dx - lastPosition!.dx;
//       final dy = center.dy - lastPosition!.dy;
//       final dz = z - lastZ!;
//       final distancePixels = sqrt(dx * dx + dy * dy + dz * dz);
//       final distanceMeters = distancePixels / estimatedPixelsPerMeter;
//       final duration = now.difference(lastTimestamp!).inMilliseconds / 1000.0;

//       if (duration > 0) {
//         final speedMps = distanceMeters / duration;
//         final speedKmph = speedMps * 3.6;

//         recentSpeeds.add(speedKmph);
//         if (recentSpeeds.length > 5) recentSpeeds.removeAt(0);

//         final avgSpeed =
//             recentSpeeds.reduce((a, b) => a + b) / recentSpeeds.length;
//         if (avgSpeed > maxSpeedKmph) maxSpeedKmph = avgSpeed;

//         setState(() {
//           speedText = '🏏 Speed: ${avgSpeed.toStringAsFixed(2)} km/h';
//           maxSpeedText = '📈 Max: ${maxSpeedKmph.toStringAsFixed(2)} km/h';
//         });
//       }
//     }

//     lastPosition = center;
//     lastTimestamp = now;
//     lastZ = z;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body:
//           _modelPath == null
//               ? const Center(child: CircularProgressIndicator())
//               : Stack(
//                 children: [
//                   YOLOView(
//                     controller: _controller,
//                     modelPath: _modelPath!,
//                     task: YOLOTask.detect,
//                     onResult: _onResults,
//                   ),
//                   Positioned(
//                     top: 40,
//                     left: 20,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           speedText,
//                           style: const TextStyle(
//                             fontSize: 20,
//                             color: Colors.yellow,
//                             fontWeight: FontWeight.bold,
//                             shadows: [
//                               Shadow(blurRadius: 4, color: Colors.black),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           maxSpeedText,
//                           style: const TextStyle(
//                             fontSize: 18,
//                             color: Colors.orange,
//                             fontWeight: FontWeight.bold,
//                             shadows: [
//                               Shadow(blurRadius: 4, color: Colors.black),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Positioned(
//                     bottom: 40,
//                     right: 20,
//                     child: FloatingActionButton(
//                       backgroundColor: _isRunning ? Colors.red : Colors.green,
//                       onPressed: _toggleDetection,
//                       child: Icon(_isRunning ? Icons.stop : Icons.play_arrow),
//                     ),
//                   ),
//                 ],
//               ),
//     );
//   }
// }

import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:ultralytics_yolo/ultralytics_yolo.dart';
import 'package:permission_handler/permission_handler.dart';

class YoloAssetScreen extends StatefulWidget {
  const YoloAssetScreen({super.key});

  @override
  State<YoloAssetScreen> createState() => _YoloAssetScreenScreenState();
}

class _YoloAssetScreenScreenState extends State<YoloAssetScreen> {
  final _controller = YOLOViewController();
  String? _modelPath;
  bool _modelReady = false;
  Offset? lastPosition;
  bool _isRunning = false;
  DateTime? lastTimestamp;
  bool _isStopped = false;
  DateTime? startTime;

  double maxSpeedKmph = 0.0;
  String speedText = '🏏 Speed: 0.00 km/h';
  String maxSpeedText = '📈 Max: 0.00 km/h';

  static const double pixelsPerMeter = 300;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  void _toggleDetection() {
    setState(() {
      _isRunning = !_isRunning;
      _isStopped = false;
      startTime = _isRunning ? DateTime.now() : null;
      lastTimestamp = null;
      lastPosition = null;
      maxSpeedKmph = 0.0;
      speedText = '🏏 Speed: 0.00 km/h';
      maxSpeedText = '📈 Max: 0.00 km/h';
    });
  }

  Future<void> _initialize() async {
    await _requestPermissions();

    final byteData = await rootBundle.load(
      // 'assets/models/yolo11n-detect.tflite',
      'assets/models/best_int8.tflite',
    );

    final dir = await getApplicationDocumentsDirectory();
    // final file = File('${dir.path}/yolo11n-detect.tflite');
    final file = File('${dir.path}/best_int8.tflite');

    await file.writeAsBytes(byteData.buffer.asUint8List());

    setState(() {
      _modelPath = file.path;
    });

    _controller.setThresholds(
      // confidenceThreshold: 0.5,
      confidenceThreshold: 0.1,
      iouThreshold: 0.45,
      numItemsThreshold: 30,
    );
  }

  Future<void> _requestPermissions() async {
    final status = await Permission.camera.request();
    if (!status.isGranted) {
      debugPrint("Camera permission denied.");
    }
  }

  // void _onResults(List<YOLOResult> results) {
  //   if (!_modelReady && results.isNotEmpty) {
  //     setState(() {
  //       _modelReady = true;
  //     });
  //     debugPrint('Model loaded and detecting!');
  //   }

  //   for (final result in results) {
  //     debugPrint(
  //       '🔍 ${result.className} ${(result.confidence * 100).toStringAsFixed(1)}% @ ${result.boundingBox}',
  //     );
  //   }
  // }

  double? lastZ;

  void _onResults(List<YOLOResult> results) {
    if (!_isRunning || _isStopped) return;

    if (!_modelReady && results.isNotEmpty) {
      setState(() {
        _modelReady = true;
      });
      debugPrint('✅ Model loaded and ready!');
    }

    final hasBall = results.any(
      (r) => r.className.toLowerCase().contains('ball'),
    );
    if (hasBall && startTime == null) {
      startTime = DateTime.now();
      debugPrint('🟢 Timer started on first ball detection');
    }

    if (startTime != null &&
        DateTime.now().difference(startTime!).inSeconds >= 3) {
      debugPrint('⏳ Auto-stopped after 3 seconds');
      setState(() {
        _isStopped = true;
        _isRunning = false;
        startTime = null;
        speedText = '🏏 Speed: 0.00 km/h';
        maxSpeedText = '📈 Max: ${maxSpeedKmph.toStringAsFixed(2)} km/h';
      });
      return;
    }

    for (final result in results) {
      if (result.className.toLowerCase().contains('ball')) {
        final box = result.boundingBox;
        final center = Offset(
          box.left + box.width / 2,
          box.top + box.height / 2,
        );
        final bboxHeight = box.height;
        final now = DateTime.now();

        if (bboxHeight <= 0) return;

        // Estimate pixels per meter using actual ball diameter
        final estimatedPixelsPerMeter = bboxHeight / 0.065; // 6.5 cm diameter
        final z = 5000 / bboxHeight;

        if (lastPosition != null && lastTimestamp != null && lastZ != null) {
          final dx = center.dx - lastPosition!.dx;
          final dy = center.dy - lastPosition!.dy;
          final dz = z - lastZ!;
          final distancePixels = sqrt(dx * dx + dy * dy + dz * dz);
          final distanceMeters = distancePixels / estimatedPixelsPerMeter;

          final duration =
              now.difference(lastTimestamp!).inMilliseconds / 1000.0;

          if (duration > 0) {
            final speedMps = distanceMeters / duration;
            final speedKmph = speedMps * 3.6;

            if (speedKmph > maxSpeedKmph) {
              maxSpeedKmph = speedKmph;
            }

            setState(() {
              speedText = '🏏 Speed: ${speedKmph.toStringAsFixed(2)} km/h';
              maxSpeedText = '📈 Max: ${maxSpeedKmph.toStringAsFixed(2)} km/h';
            });
          }
        }

        lastPosition = center;
        lastTimestamp = now;
        lastZ = z;
        break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
          _modelPath == null
              ? const Center(child: CircularProgressIndicator())
              : Stack(
                children: [
                  YOLOView(
                    controller: _controller,
                    modelPath: _modelPath!,
                    task: YOLOTask.detect,
                    onResult: _onResults,
                  ),
                  Positioned(
                    top: 40,
                    left: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          speedText,
                          style: const TextStyle(
                            fontSize: 20,
                            color: Colors.yellow,
                            fontWeight: FontWeight.bold,
                            shadows: [
                              Shadow(blurRadius: 4, color: Colors.black),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          maxSpeedText,
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                            shadows: [
                              Shadow(blurRadius: 4, color: Colors.black),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Positioned(
                    bottom: 40,
                    right: 20,
                    child: FloatingActionButton(
                      backgroundColor: _isRunning ? Colors.red : Colors.green,
                      onPressed: _toggleDetection,
                      child: Icon(_isRunning ? Icons.stop : Icons.play_arrow),
                    ),
                  ),
                ],
              ),
    );
  }
}

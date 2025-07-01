// import 'dart:io';
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:flutter_pytorch/flutter_pytorch.dart';
// import 'package:flutter_pytorch/pigeon.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:video_thumbnail/video_thumbnail.dart';
// import 'package:video_player/video_player.dart';

// class VideoController extends GetxController {
//   Map<String, double> frameAspectRatios = {};

//   late ModelObjectDetection objectModel;
//   List<File> frames = [];
//   Map<int, List<ResultObjectDetection?>> detectionsPerFrame = {};
//   bool isLoading = false;

//   @override
//   void onInit() {
//     super.onInit();
//     loadModel();
//   }

//   Future<void> loadModel() async {
//     objectModel = await FlutterPytorch.loadObjectDetectionModel(
//       "assets/models/yolov5s.torchscript",
//       80,
//       640,
//       640,
//       labelPath: "assets/labels/labels.txt",
//     );
//   }

//   Future<File> _saveTempFile(Uint8List bytes, String fileName) async {
//     final directory = await getTemporaryDirectory();
//     final path = '${directory.path}/$fileName';
//     final file = File(path);
//     await file.writeAsBytes(bytes);
//     return file;
//   }

//   Future<void> pickVideoAndDetectObjects() async {
//     final picker = ImagePicker();
//     final video = await picker.pickVideo(source: ImageSource.gallery);
//     if (video == null) return;

//     frames.clear();
//     detectionsPerFrame.clear();
//     isLoading = true;
//     update();

//     final videoPath = video.path;

//     final videoPlayerController = VideoPlayerController.file(File(videoPath));
//     await videoPlayerController.initialize();
//     final totalDurationMs = videoPlayerController.value.duration.inMilliseconds;

//     const int intervalMs = 500;

//     for (int timeMs = 0; timeMs < totalDurationMs; timeMs += intervalMs) {
//       final Uint8List? bytes = await VideoThumbnail.thumbnailData(
//         video: videoPath,
//         timeMs: timeMs,
//         imageFormat: ImageFormat.PNG,
//         quality: 75,
//       );

//       if (bytes != null) {
//         final tempFile = await _saveTempFile(bytes, 'thumb_$timeMs.png');
//         frames.add(tempFile);

//         final preds = await objectModel.getImagePrediction(
//           bytes,
//           minimumScore: 0.3,
//           IOUThershold: 0.5,
//         );

//         detectionsPerFrame[frames.length - 1] = preds;

//         final decodedImage = await decodeImageFromList(bytes);
//         final originalWidth = decodedImage.width;
//         final originalHeight = decodedImage.height;

//         // Save aspect ratio (width / height) OR (height / width based on usage)
//         frameAspectRatios[tempFile.path] = originalWidth / originalHeight;

//         // UI update per frame
//         update();
//         await Future.delayed(Duration.zero);
//       }
//     }

//     isLoading = false;
//     update();
//   }
// }

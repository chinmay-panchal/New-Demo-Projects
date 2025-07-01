// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:new_demo/ImageDetection/video_controller.dart';

// class VideoScreen extends StatelessWidget {
//   const VideoScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(VideoController());

//     return Scaffold(
//       appBar: AppBar(title: const Text("Gallery Video Detection")),
//       body: GetBuilder<VideoController>(
//         builder: (vc) {
//           return Column(
//             children: [
//               ElevatedButton(
//                 onPressed: vc.pickVideoAndDetectObjects,
//                 child: const Text("Pick Video"),
//               ),
//               const SizedBox(height: 10),

//               // Show loading indicator, but DO NOT block the frame list
//               if (vc.isLoading) const LinearProgressIndicator(),

//               // Always show the list
//               Expanded(
//                 child: ListView.builder(
//                   itemCount: vc.frames.length,
//                   itemBuilder: (context, index) {
//                     final frame = vc.frames[index];
//                     final detections = vc.detectionsPerFrame[index] ?? [];

//                     return Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 8.0),
//                       child: LayoutBuilder(
//                         builder: (context, constraints) {
//                           final double displayWidth = constraints.maxWidth;

//                           // Get aspect ratio from controller
//                           final aspectRatio =
//                               vc.frameAspectRatios[frame.path] ?? (16 / 9);
//                           final double displayHeight =
//                               displayWidth / aspectRatio;

//                           // Print original width and height (optional for debug)
//                           final originalWidth = (aspectRatio * displayHeight)
//                               .toStringAsFixed(2);
//                           debugPrint(
//                             "Original Width: $originalWidth | Aspect Ratio: $aspectRatio",
//                           );

//                           return SizedBox(
//                             width: displayWidth,
//                             height: displayHeight,
//                             child: vc.objectModel.renderBoxesOnImage(
//                               frame,
//                               detections,
//                             ),
//                           );
//                         },
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }

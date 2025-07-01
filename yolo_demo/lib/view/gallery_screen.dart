import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yolo_demo/controller/video_thumbnail_controller.dart';

class VideoDetectionScreen extends StatelessWidget {
  VideoDetectionScreen({super.key});
  final controller = Get.put(VideoThumbnailController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('YOLOv8 Video Detection')),
      body: GetBuilder<VideoThumbnailController>(
        builder: (controller) {
          return Column(
            children: [
              ElevatedButton(
                onPressed: controller.pickVideoAndGenerateThumbnails,
                child: const Text('Pick Video & Detect'),
              ),
              const SizedBox(height: 10),

              // Show loader above list
              if (controller.isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: CircularProgressIndicator(),
                ),

              // Always show ListView if any thumbnails exist
              if (controller.thumbnails.isNotEmpty)
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: controller.thumbnails.length,
                    itemBuilder: (context, index) {
                      final frame = controller.thumbnails[index];
                      final detections = controller.detectionResults[index];

                      return Card(
                        elevation: 4,
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LayoutBuilder(
                              builder: (context, constraints) {
                                final double displayWidth =
                                    constraints.maxWidth;
                                final double displayHeight =
                                    displayWidth * (144 / 256);

                                return SizedBox(
                                  width: displayWidth,
                                  height: displayHeight,
                                  child: Stack(
                                    children: [
                                      Image.memory(
                                        frame,
                                        width: displayWidth,
                                        height: displayHeight,
                                        fit: BoxFit.cover,
                                      ),
                                      ...detections.map((result) {
                                        final box = result['box'];
                                        final tag = result['tag'];
                                        final conf = (box[4] * 100)
                                            .toStringAsFixed(1);

                                        final double scaleX =
                                            displayWidth / 256;
                                        final double scaleY =
                                            displayHeight / 144;

                                        final double x = box[0] * scaleX;
                                        final double y = box[1] * scaleY;
                                        double w = (box[2] - box[0]) * scaleX;
                                        double h = (box[3] - box[1]) * scaleY;

                                        print(
                                          "Corrected box width: $w, height: $h",
                                        );

                                        print(
                                          "box[0]:${box[0]} box[1]:${box[1]} box[2]:${box[2]}, box[3]:${box[3]}",
                                        );
                                        print("tag: $tag");
                                        print("Confidence: $conf");
                                        print(
                                          "→ Width: ${box[2] - box[0]}, Height: ${box[3] - box[1]}\n\n",
                                        );

                                        // if ((box[2] - box[0]) <= 1 ||
                                        //     (box[3] - box[1]) <= 1) {
                                        //   print("skipped");
                                        //   return const SizedBox.shrink();
                                        // }

                                        return Positioned(
                                          // left: 200,
                                          // top: 200,
                                          width: 200, //  w
                                          height: 200, // h
                                          child: Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Colors.pinkAccent,
                                                width: 2,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Align(
                                              alignment: Alignment.topLeft,
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 4,
                                                      vertical: 2,
                                                    ),
                                                color: Colors.greenAccent
                                                    .withOpacity(0.7),
                                                child: Text(
                                                  '$tag $conf%',
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ],
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 6),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child:
                                  detections.isEmpty
                                      ? const Text(
                                        "No objects detected.",
                                        style: TextStyle(color: Colors.grey),
                                      )
                                      : Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children:
                                            detections.map((item) {
                                              final tag = item['tag'];
                                              final conf = (item['box'][4] *
                                                      100)
                                                  .toStringAsFixed(1);
                                              return Text(
                                                "$tag - $conf%",
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              );
                                            }).toList(),
                                      ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

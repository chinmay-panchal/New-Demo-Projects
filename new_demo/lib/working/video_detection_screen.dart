import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_demo/working/video_controller.dart';

class VideoDetectionScreen extends StatelessWidget {
  VideoDetectionScreen({super.key});
  final controller = Get.put(VideoThumbnailController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('YOLOv8 Video Detection')),
      body: GetBuilder<VideoThumbnailController>(
        builder: (c) {
          return Column(
            children: [
              ElevatedButton(
                onPressed: c.pickVideoAndGenerateThumbnails,
                child: const Text('Pick Video & Detect'),
              ),
              const SizedBox(height: 10),

              if (c.isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: CircularProgressIndicator(),
                ),

              if (c.thumbnails.isNotEmpty)
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: c.thumbnails.length,
                    itemBuilder: (context, index) {
                      final frame = c.thumbnails[index];
                      final detections =
                          (index < c.detectionResults.length)
                              ? c.detectionResults[index]
                              : [];

                      return Card(
                        elevation: 3,
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AspectRatio(
                              aspectRatio: 256 / 144,
                              child: Stack(
                                children: [
                                  Image.memory(
                                    frame,
                                    width: double.infinity,
                                    height: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                  ...detections.map((result) {
                                    final box = result['box'];
                                    final tag = result['tag'];
                                    final conf = (box[4] * 100).toStringAsFixed(
                                      1,
                                    );

                                    final displayWidth = 256.0;
                                    final displayHeight = 144.0;

                                    final scaleX = displayWidth / 256;
                                    final scaleY = displayHeight / 144;

                                    final x = box[0] * scaleX;
                                    final y = box[1] * scaleY;
                                    final w = (box[2] - box[0]) * scaleX;
                                    final h = (box[3] - box[1]) * scaleY;

                                    return Positioned(
                                      left: x,
                                      top: y,
                                      width: w,
                                      height: h,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: Colors.pinkAccent,
                                            width: 2,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Align(
                                          alignment: Alignment.topLeft,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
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

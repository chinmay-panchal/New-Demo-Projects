import 'package:chatgpt_ui/components/container_button.dart';
import 'package:flutter/material.dart';

class MainContainer extends StatelessWidget {
  const MainContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      constraints: BoxConstraints(maxHeight: 100, maxWidth: 820),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 65, 65, 65),

        border: Border.all(color: const Color.fromARGB(255, 78, 78, 78)),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: "Ask anything",
              contentPadding: EdgeInsets.all(0),
              border: InputBorder.none,
            ),
          ),
          SizedBox(height: 4),
          Row(
            children: [
              ContainerButton(logo: Icon(Icons.add)),
              SizedBox(width: 4),
              ContainerButton(
                logo: Icon(Icons.bluetooth, size: 17),
                title: "Search",
              ),
              SizedBox(width: 4),

              ContainerButton(
                logo: Icon(Icons.notification_add, size: 17),
                title: "Reason",
              ),
              SizedBox(width: 4),

              ContainerButton(
                logo: Icon(Icons.notification_add, size: 17),
                title: "Deep Research",
              ),
              SizedBox(width: 4),

              ContainerButton(
                logo: Icon(Icons.notification_add, size: 17),
                title: "Create Image",
              ),
              SizedBox(width: 4),

              ContainerButton(logo: Icon(Icons.draw_rounded)),
              Spacer(),
              ContainerButton(logo: Icon(Icons.speaker)),
              SizedBox(width: 4),

              ContainerButton(
                logo: Icon(Icons.speaker, size: 17, color: Colors.black),
                background: Colors.white,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

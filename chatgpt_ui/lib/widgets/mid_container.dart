import 'package:chatgpt_ui/components/container_button.dart';
import 'package:flutter/material.dart';

class MidContainer extends StatelessWidget {
  const MidContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      constraints: BoxConstraints(maxHeight: 100, maxWidth: 690),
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
              ContainerButton(logo: Icon(Icons.security_rounded)),
              SizedBox(width: 4),
              ContainerButton(logo: Icon(Icons.light)),
              SizedBox(width: 4),
              ContainerButton(logo: Icon(Icons.telegram)),
              SizedBox(width: 4),
              ContainerButton(logo: Icon(Icons.headset_sharp)),
              SizedBox(width: 4),
              ContainerButton(logo: Icon(Icons.pending)),
              SizedBox(width: 4),
              Spacer(),
              ContainerButton(logo: Icon(Icons.mic)),
              SizedBox(width: 4),
              ContainerButton(
                logo: Icon(Icons.voice_chat, size: 17, color: Colors.black),
                background: Colors.white,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

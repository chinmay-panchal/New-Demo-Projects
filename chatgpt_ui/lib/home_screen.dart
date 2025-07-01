import 'dart:ui';

import 'package:chatgpt_ui/components/container_button.dart';
import 'package:chatgpt_ui/widgets/main_container.dart';
import 'package:chatgpt_ui/widgets/mid_container.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    print("rebuild");
    final width = MediaQuery.of(context).size.width;
    print('Screen width: $width');
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leadingWidth: width > 760 ? 256 : 56,
        leading:
            width > 760
                ? Row(
                  children: [
                    SizedBox(width: 16),
                    Icon(Icons.wordpress_outlined),
                    SizedBox(width: 8),
                    Icon(Icons.pending),
                    SizedBox(width: 16),
                    InkWell(
                      onTap: () {},
                      child: Container(
                        child: Row(
                          children: [
                            Text(
                              'ChatGPT 4',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 4),
                            Icon(Icons.expand_more, color: Colors.white),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
                : Icon(Icons.ads_click),
        title:
            width > 760
                ? Text('')
                : Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      child: Row(
                        children: [
                          Text(
                            'ChatGPT 4', // or 'ChatGPT'
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(Icons.expand_more, color: Colors.white),
                        ],
                      ),
                    ),
                  ],
                ),
        actions:
            width > 760
                ? [
                  ContainerButton(
                    logo: Icon(Icons.chat),
                    title: "Temporary",
                    background: Colors.black,
                  ),
                  SizedBox(width: 8),
                  SizedBox(
                    width: 30,
                    height: 30,
                    child: FloatingActionButton(
                      onPressed: () {},
                      child: Text("SW"),
                      shape: CircleBorder(),
                      backgroundColor: Colors.blue,
                    ),
                  ),
                  SizedBox(width: 16),
                ]
                : [Icon(Icons.telegram, size: 30), SizedBox(width: 16)],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final isSmall = width < 514;

          if (width < 514) {
            // Use Stack for small screens: text centered, container at bottom
            return Stack(
              children: [
                Align(
                  alignment: Alignment(0, -0.4),
                  child: Text(
                    "What can I help with?",
                    style: TextStyle(fontSize: 28),
                    textAlign: TextAlign.center,
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      bottom: 20,
                      left: 16,
                      right: 16,
                    ),
                    child: MidContainer(),
                  ),
                ),
              ],
            );
          } else {
            // Use Column for larger screens: no overlap, everything centered with space
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "What can I help with?",
                    style: TextStyle(fontSize: 28),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: width > 1014 ? MainContainer() : MidContainer(),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}

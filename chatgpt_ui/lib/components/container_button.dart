import 'package:flutter/material.dart';

class ContainerButton extends StatelessWidget {
  final String? title;
  final Icon? logo;
  final Color? background;
  const ContainerButton({super.key, this.title, this.background, this.logo});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      padding: title != null ? EdgeInsets.all(8) : EdgeInsets.all(0),
      decoration: BoxDecoration(
        shape: title == null ? BoxShape.circle : BoxShape.rectangle,
        border: Border.all(width: 1, color: Color.fromARGB(255, 78, 78, 78)),
        borderRadius: title == null ? null : BorderRadius.circular(24),
        color: background ?? Color.fromARGB(255, 63, 63, 63),
      ),
      child:
          title == null
              ? IconButton(
                onPressed: () {},
                icon: logo ?? Icon(Icons.abc),
                iconSize: 20,
              )
              : Row(
                children: [
                  logo ?? Icon(Icons.abc, size: 1),
                  SizedBox(width: 4),
                  Text(
                    title ?? '',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
    );
  }
}

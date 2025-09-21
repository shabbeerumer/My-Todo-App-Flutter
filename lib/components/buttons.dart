import 'package:flutter/material.dart';

class MyButtons extends StatelessWidget {
  String text;
  VoidCallback ontap;
   MyButtons({super.key , required this.text , required this.ontap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
            color: Colors.yellow,
            borderRadius: BorderRadius.circular(10)
        ),
        child: Center(child: Text(text)),
      ),
    );
  }
}

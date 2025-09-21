import 'package:flutter/material.dart';

class MySizedBox extends StatelessWidget {
  double height;
  double width;
   MySizedBox({super.key, this.height = 0 , this.width = 0});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
    );
  }
}

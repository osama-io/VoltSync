import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

 import '../constants/constants.dart';

class CircularUserAvatar extends StatelessWidget {
  final String imagePath;
  final double radius;
  final Color? borderColor;

  const CircularUserAvatar({
    required this.radius,
    required this.imagePath,
    this.borderColor = kWhiteColor,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius.h,
      backgroundColor: borderColor,
      child: CircleAvatar(
        radius: (radius - 0.3).h,
        backgroundImage: AssetImage(imagePath),
      ),
    );
  }
}

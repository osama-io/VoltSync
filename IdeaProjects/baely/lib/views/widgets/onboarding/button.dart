 import 'package:flutter/material.dart';

import '../../../core/constants/constants.dart';

class Button extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color buttonColor;
  final VoidCallback onTap;



    const Button(
      {super.key,
      required this.icon,
      required this.text,
        required this.onTap,



      required this.buttonColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: MaterialButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(7),
        ),
        color: buttonColor,
        height: 50,
        onPressed: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              text,
              style: kButtonTextStyle,
            ),
            Icon(
              icon,
              color: Colors.white,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

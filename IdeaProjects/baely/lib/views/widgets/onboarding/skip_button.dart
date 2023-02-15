import 'package:baely/core/constants/constants.dart';
 import 'package:flutter/material.dart';

class SkipButton extends StatelessWidget {
  const SkipButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(7),
      ),
      color: kWhiteColor,
      height: 50,
      onPressed: () {},
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
          'Skip',
            style: kButtonTextStyle.copyWith(
              color: kPrimaryColor
            ),
          ),
        ],
      ),
    );
  }
}

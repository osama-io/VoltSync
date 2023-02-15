
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../constants/constants.dart';

class HelpSupportButton extends StatelessWidget {
  const HelpSupportButton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(
                  7.0),
            ),
            onSurface: kPrimaryColor,
            side: const BorderSide(
                color: kPrimaryColor,
                width: 2)),
        onPressed: () {},
        child: Row(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [
            Center(
              child: Text(
                "Help & Support",
                style: kTextStyle.copyWith(
                    color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../constants/constants.dart';

class DeactivateButton extends StatelessWidget {
  const DeactivateButton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(7),
      ),
      color: kBackgroundColor,
      height: 55,
      onPressed: () {},
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.center,
        children: [
          Center(
            child: Text(
              "Deactivate Account",
              style: kTextStyle.copyWith(
                  fontWeight:
                  FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
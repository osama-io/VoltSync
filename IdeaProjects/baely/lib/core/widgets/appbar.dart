import 'package:baely/core/widgets/user_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sizer/sizer.dart';

import '../constants/constants.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      flexibleSpace: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/appbar-bg.png'),
                fit: BoxFit.fill)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 3.h,
              ),
              Text(
                "Recent Activity",
                style: kTextStyle.copyWith(color: kWhiteColor),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const CircularUserAvatar(
                        radius: 4,
                        imagePath: "assets/img_1.png",
                        borderColor: kAccentColor,
                      ),
                      SizedBox(
                        width: 5.w,
                      ),
                      const CircularUserAvatar(
                        radius: 4,
                        imagePath: "assets/img.png",
                        borderColor: kAccentColor,
                      ),
                    ],
                  ),
                  SvgPicture.asset("assets/calendar.svg")
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
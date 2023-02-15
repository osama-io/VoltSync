import 'package:baely/core/constants/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

 import '../../core/widgets/user_avatar.dart';
import '../widgets/onboarding/button.dart';

class PairingSuccessfulView extends StatelessWidget {
  const PairingSuccessfulView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAccentColor,
      body: SizedBox(
        height: 100.h,
        width: 100.h,
        child: Stack(
          children: [
            SvgPicture.asset(
              "assets/bg.svg",
              height: 100.h,
              width: 100.w,
            ),
            Padding(
              padding:   const EdgeInsets.symmetric(horizontal: 14.0),
              child: Column(
                children: [
                  Expanded(
                      flex: 1,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Baely",
                                style:  GoogleFonts.raleway(
                                    color: kWhiteColor,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w400),
                              ),
                              Text(
                                "Help",
                                style:   GoogleFonts.raleway(
                                    color: kWhiteColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400),
                              ),
                            ],
                          ),
                          Text(
                            "Pairing Successful!",
                            style:   GoogleFonts.raleway(
                                color: kWhiteColor,
                                fontSize: 20,
                                fontWeight: FontWeight.w700),
                          ),
                          Column(
                            children: [
                                 const CircularUserAvatar(
                                   radius: 8,
                                   imagePath: "" ,


                               ),
                              SizedBox(
                                height: 1.h,
                              ),
                              Container(
                                decoration: BoxDecoration(
                                    color: kWhiteColor,
                                    borderRadius: BorderRadius.circular(50)),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8.0, horizontal: 20),
                                  child: Text("Fnatic Ninja",
                                      style:   GoogleFonts.raleway(
                                          color: kTextColorMain,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700)),
                                ),
                              )
                            ],
                          ),
                        ],
                      )),
                  Expanded(
                      flex: 1,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 8.h,
                                backgroundColor: kWhiteColor,
                                child: CircleAvatar(
                                  radius: 7.5.h,
                                  backgroundImage: const AssetImage(''),
                                ),
                              ),
                              SizedBox(
                                height: 1.h,
                              ),
                              Container(
                                decoration: BoxDecoration(
                                    color: kWhiteColor,
                                    borderRadius: BorderRadius.circular(50)),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8.0, horizontal: 20),
                                  child: Text("Fnatic Ninja",
                                      style:   GoogleFonts.raleway(
                                          color: kTextColorMain,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700)),
                                ),
                              )
                            ],
                          ),
                            Padding(
                            padding: const EdgeInsets.only(top: 50.0),
                            child: Button(
                              onTap: (){},
                              buttonColor: kAccentColor,
                              icon: Icons.arrow_forward,
                              text: 'Continue',

                            ),
                          )
                        ],
                      )),
                ],
              ),
            )
            ],
        ),
      ),
    );
  }
}

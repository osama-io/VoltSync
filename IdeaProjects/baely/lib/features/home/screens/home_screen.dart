import 'package:baely/core/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../../core/widgets/appbar.dart';
import '../../../core/widgets/card_button.dart';
import '../../../core/widgets/card_title.dart';
import '../../../core/widgets/couple_avatars.dart';
import '../../../core/widgets/heading_widget.dart';
import '../../../core/widgets/user_avatar.dart';
import '../../../core/widgets/view_all_button.dart';
import '../../../views/widgets/onboarding/text_form_field_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isCardVisible = false;
  final TextEditingController _commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar:   PreferredSize(
        preferredSize: Size.fromHeight(80),
        child: CustomAppBar(),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ///Start an activity
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                    color: kWhiteColor, borderRadius: BorderRadius.circular(7)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Start an activity",
                        style: kButtonTextStyle.copyWith(
                            color: kPrimaryColor, fontStyle: FontStyle.italic),
                      ),
                      MaterialButton(
                        height: 70,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(7.0),
                        ),
                        color: kAccentColor,
                        onPressed: () {
                          setState(() {
                            _isCardVisible = !_isCardVisible;
                          });
                        },
                        child: SvgPicture.asset("assets/attach.svg"),
                      )
                    ],
                  ),
                ),
              ),
            ),
            Visibility(
              visible: _isCardVisible,
              child: Card(
                elevation: 0,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(16, 28, 21, 28),
                  height: 188,
                  decoration: const BoxDecoration(
                    color: Color(0xffffffff),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 86, 36),
                        // padding: const EdgeInsets.fromLTRB(4.75, 0, 0, 0),
                        width: double.infinity,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 12.75, 0),
                              width: 10.5,
                              height: 10.83,
                              child: SvgPicture.asset(
                                "assets/attach.svg",
                                color: kPrimaryColor,
                              ),
                            ),
                            Text(
                              'Start an Activity with Sabrina!',
                              style: GoogleFonts.raleway(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                height: 1.175,
                                color: const Color(0xff2c215f),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 77,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              margin:
                                  const EdgeInsets.fromLTRB(0, 3.13, 8.5, 5),
                              height: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.fromLTRB(
                                        0, 0, 0, 21.13),
                                    width: 22.92,
                                    height: 18.75,
                                    child: SvgPicture.asset(
                                      "assets/image.svg",
                                    ),
                                  ),
                                  Container(
                                    constraints: const BoxConstraints(
                                      maxWidth: 71,
                                    ),
                                    child: Text(
                                      'Memory or a Photo',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.raleway(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        height: 1.175,
                                        color: const Color(0xff2c215f),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const VerticalDivider(),
                            Container(
                              margin:
                                  const EdgeInsets.fromLTRB(0, 1.04, 4.5, 0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.fromLTRB(
                                        0, 0, 0, 19.04),
                                    width: 22.92,
                                    height: 22.92,
                                    child: SvgPicture.asset(
                                      "assets/question.svg",
                                    ),
                                  ),
                                  Container(
                                    constraints: const BoxConstraints(
                                      maxWidth: 79,
                                    ),
                                    child: Text(
                                      'Answer from question pack',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.raleway(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        height: 1.175,
                                        color: const Color(0xff2c215f),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const VerticalDivider(),
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 16.5, 0),
                              padding: const EdgeInsets.fromLTRB(0, 3.12, 0, 0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.fromLTRB(
                                        0, 0, 0, 21.12),
                                    width: 18.75,
                                    height: 18.75,
                                    child: SvgPicture.asset(
                                      "assets/bucket list.svg",
                                      color: kPrimaryColor,
                                      width: 18.75,
                                      height: 18.75,
                                    ),
                                  ),
                                  Text(
                                    'Bucketlist',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.raleway(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      height: 1.175,
                                      color: const Color(0xff2c215f),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const VerticalDivider(),
                            Container(

                              margin: const EdgeInsets.fromLTRB(0, 2.08, 0, 0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                     margin: const EdgeInsets.fromLTRB(
                                        0.99, 0, 0, 20.08),
                                    width: 20.99,
                                    height: 20.84,
                                    child: SvgPicture.asset(
                                      "assets/play a game.svg",
                                    ),
                                  ),
                                  Text(
                                     'Play a Game',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.raleway(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      height: 1.175,
                                      color: const Color(0xff2c215f),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            /// Reminders

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 133,
                        height: 24,
                        decoration: BoxDecoration(
                          color: const Color(0x0f5f0688),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            'Your Reminders',
                            style: GoogleFonts.raleway(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              height: 1.175,
                              color: const Color(0xff5f0688),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 1.h,
                  ),
                  SizedBox(
                    height: 20.h,
                    width: 100.w,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        Stack(
                          children: [
                            Container(
                              padding: const EdgeInsets.fromLTRB(
                                  13, 37.5, 33, 37.54),
                              width: 253,
                              height: 136,
                              decoration: BoxDecoration(
                                color: const Color(0xffffffff),
                                borderRadius: BorderRadius.circular(7),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.fromLTRB(
                                        0, 3.31, 11.52, 0),
                                    width: 58.48,
                                    height: 57.65,
                                    child: SvgPicture.asset(
                                      "assets/cake.svg",
                                      width: 58.48,
                                      height: 57.65,
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.fromLTRB(
                                        0, 0, 0, 1.96),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          margin: const EdgeInsets.fromLTRB(
                                              0, 0, 0, 5),
                                          constraints: const BoxConstraints(
                                            maxWidth: 137,
                                          ),
                                          child: Text(
                                            'Sabrina’s Birthday is coming soon!',
                                            style: GoogleFonts.raleway(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                              height: 1.175,
                                              color: const Color(0xff2c215f),
                                            ),
                                          ),
                                        ),
                                        Text(
                                          '10th May 2022',
                                          style: GoogleFonts.raleway(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w400,
                                            height: 1.175,
                                            color: const Color(0xff2c215f),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Stack(
                          children: [
                            Container(
                              padding: const EdgeInsets.fromLTRB(
                                  13, 37.5, 33, 37.54),
                              width: 253,
                              height: 136,
                              decoration: BoxDecoration(
                                color: const Color(0xffffffff),
                                borderRadius: BorderRadius.circular(7),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.fromLTRB(
                                        0, 3.31, 11.52, 0),
                                    width: 58.48,
                                    height: 57.65,
                                    child: SvgPicture.asset(
                                      "assets/cake.svg",
                                      width: 58.48,
                                      height: 57.65,
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.fromLTRB(
                                        0, 0, 0, 1.96),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          margin: const EdgeInsets.fromLTRB(
                                              0, 0, 0, 5),
                                          constraints: const BoxConstraints(
                                            maxWidth: 137,
                                          ),
                                          child: Text(
                                            'Sabrina’s Birthday is coming soon!',
                                            style: GoogleFonts.raleway(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                              height: 1.175,
                                              color: const Color(0xff2c215f),
                                            ),
                                          ),
                                        ),
                                        Text(
                                          '10th May 2022',
                                          style: GoogleFonts.raleway(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w400,
                                            height: 1.175,
                                            color: const Color(0xff2c215f),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Stack(
                          children: [
                            Container(
                              padding: const EdgeInsets.fromLTRB(
                                  13, 37.5, 33, 37.54),
                              width: 253,
                              height: 136,
                              decoration: BoxDecoration(
                                color: const Color(0xffffffff),
                                borderRadius: BorderRadius.circular(7),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.fromLTRB(
                                        0, 3.31, 11.52, 0),
                                    width: 58.48,
                                    height: 57.65,
                                    child: SvgPicture.asset(
                                      "assets/cake.svg",
                                      width: 58.48,
                                      height: 57.65,
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.fromLTRB(
                                        0, 0, 0, 1.96),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          margin: const EdgeInsets.fromLTRB(
                                              0, 0, 0, 5),
                                          constraints: const BoxConstraints(
                                            maxWidth: 137,
                                          ),
                                          child: Text(
                                            'Sabrina’s Birthday is coming soon!',
                                            style: GoogleFonts.raleway(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                              height: 1.175,
                                              color: const Color(0xff2c215f),
                                            ),
                                          ),
                                        ),
                                        Text(
                                          '10th May 2022',
                                          style: GoogleFonts.raleway(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w400,
                                            height: 1.175,
                                            color: const Color(0xff2c215f),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /// All bucket's List

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const HeadingWidget(
                    italicWord: "All ",
                    title: "BucketLists",
                  ),
                  ViewAllButton(
                    label: "View All",
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 22.h,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                    padding: const EdgeInsets.fromLTRB(18.5, 10.5, 18.5, 10.5),
                    width: 255,
                    height: 200,
                    decoration: BoxDecoration(
                      color: const Color(0xffffffff),
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CoupleAvatars(),
                        Container(
                          margin: const EdgeInsets.fromLTRB(0, 0, 0, 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const CardTitle(
                                title: "Movies to Watch\n",
                              ),
                              Text(
                                '5 Items added',
                                style: GoogleFonts.raleway(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w300,
                                  height: 1.175,
                                  color: const Color(0xff2c215f),
                                ),
                              ),
                            ],
                          ),
                        ),

                        ///button
                        const CardButton(
                          label: "View",
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                    padding: const EdgeInsets.fromLTRB(18.5, 10.5, 18.5, 10.5),
                    width: 255,
                    height: 200,
                    decoration: BoxDecoration(
                      color: const Color(0xffffffff),
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CoupleAvatars(),
                        Container(
                          margin: const EdgeInsets.fromLTRB(0, 0, 0, 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Movies to Watch\n',
                                style: GoogleFonts.raleway(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  height: 1.175,
                                  color: const Color(0xff2c215f),
                                ),
                              ),
                              Text(
                                '5 Items added',
                                style: GoogleFonts.raleway(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w300,
                                  height: 1.175,
                                  color: const Color(0xff2c215f),
                                ),
                              ),
                            ],
                          ),
                        ),

                        ///button
                        const CardButton(
                          label: "View",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /// Memories Card
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: const [
                  HeadingWidget(title: "Your Memories"),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Container(
                color: Colors.white,
                child: Column(
                  children: [
                    Column(
                      children: [
                        Row(
                          children: [
                            const CircularUserAvatar(
                                radius: 2.5, imagePath: "assets/img_1.png"),
                            SizedBox(
                              width: 1.h,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const CardTitle(
                                    title: "Sabrina Posted a Memory"),
                                Text(
                                  '20-12-2022',
                                  style: GoogleFonts.raleway(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w300,
                                    height: 1.1,
                                    color: kPrimaryColor,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                        const Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Placeholder(
                            fallbackHeight: 300,
                          ),
                        )
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                            color: kPrimaryColor.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(7)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "View All Comments(6)",
                              style: GoogleFonts.raleway(
                                  fontSize: 18,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400),
                            ),
                            SizedBox(
                              height: 2.h,
                            ),
                            Row(
                              children:   [
                                CircularUserAvatar(
                                    radius: 2.5, imagePath: "assets/img_1.png"),
                                SizedBox(
                                  width: 2.h,
                                ),
                                Expanded(child: TextField(

                                  decoration: InputDecoration(
                                    hintText: "Write a message",
                                    hintStyle:   GoogleFonts.raleway(
                                        fontSize: 14,
                                        fontStyle: FontStyle.italic,
                                        color: kTextColorMain,
                                        fontWeight: FontWeight.w400),
                                    fillColor: kWhiteColor,
                                    filled: true,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(7),
                                      borderSide: const BorderSide(
                                        width: 0,
                                        style: BorderStyle.none,
                                      ),
                                    ),
                                    contentPadding: const EdgeInsets.all(16),
                                  ),
                                ))


                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// daily task card
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const HeadingWidget(
                    italicWord: "Other ",
                    title: "Question Pack",
                  ),
                  ViewAllButton(
                    label: "View All ",
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 22.h,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                    padding: const EdgeInsets.fromLTRB(18.5, 10.5, 18.5, 10.5),
                    width: 255,
                    height: 200,
                    decoration: BoxDecoration(
                      color: const Color(0xffffffff),
                      // color: Colors.greenAccent,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CoupleAvatars(),
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.fromLTRB(0, 15, 0, 15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'INCOMPLETE',
                                  style: GoogleFonts.raleway(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w300,
                                    height: 1.175,
                                    color: kPrimaryColor,
                                  ),
                                ),
                                const CardTitle(
                                  title: "Physical Intimacy",
                                ),
                                Text(
                                  'Total Question: 3/5',
                                  style: GoogleFonts.raleway(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w300,
                                    height: 1.175,
                                    color: const Color(0xff2c215f),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        ///button
                        const CardButton(
                          label: "Complete the Quiz",
                          bgColor: kAccentColor,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                    padding: const EdgeInsets.fromLTRB(18.5, 10.5, 18.5, 10.5),
                    width: 255,
                    height: 200,
                    decoration: BoxDecoration(
                      color: const Color(0xffffffff),
                      // color: Colors.greenAccent,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CoupleAvatars(),
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.fromLTRB(0, 15, 0, 15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'INCOMPLETE',
                                  style: GoogleFonts.raleway(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w300,
                                    height: 1.175,
                                    color: kPrimaryColor,
                                  ),
                                ),
                                const CardTitle(
                                  title: "Physical Intimacy",
                                ),
                                Text(
                                  'Total Question: 3/5',
                                  style: GoogleFonts.raleway(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w300,
                                    height: 1.175,
                                    color: const Color(0xff2c215f),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        ///button
                        const CardButton(
                          label: "Complete the Quiz",
                          bgColor: kAccentColor,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            ///
            const SizedBox(
              height: 50,
            ),
            Container(
              padding: const EdgeInsets.all(10),
              color: Colors.white,
              child: Column(
                children: [
                  SizedBox(
                    width: 144,
                    height: 24,
                    child: Text(
                      'Your Daily Task',
                      style: GoogleFonts.raleway(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        height: 1.175,
                        color: const Color(0xff2c215f),
                      ),
                    ),
                  ),
                  Container(
                    width: 375,
                    height: 272,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          margin: const EdgeInsets.fromLTRB(0, 0, 0, 10),
                          width: double.infinity,
                          height: 20,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 124,
                                top: 0,
                                child: Container(
                                  width: 92,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Today’s Tasks',
                                      style: GoogleFonts.raleway(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w400,
                                        height: 1.175,
                                        color: const Color(0xff5e0688),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(1, 0, 0, 0),
                          padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                          width: 342,
                          decoration: BoxDecoration(
                            color: const Color(0xffffffff),
                            borderRadius: BorderRadius.circular(7),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x1c1c1440),
                                offset: Offset(0, 4),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: const EdgeInsets.fromLTRB(0, 0, 0, 10),
                                width: 113,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: const Color(0xfff7f3f9),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Center(
                                  child: Text(
                                    'Daily Activity',
                                    style: GoogleFonts.raleway(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      height: 1.175,
                                      color: const Color(0xff5e0688),
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.fromLTRB(0, 0, 0, 9),
                                child: Text(
                                  ' Question about Gift Giving',
                                  style: GoogleFonts.raleway(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    height: 1.175,
                                    color: const Color(0xff2c215f),
                                  ),
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.fromLTRB(0, 0, 0, 10),
                                width: double.infinity,
                                height: 116,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(7),
                                  image: const DecorationImage(
                                    fit: BoxFit.cover,
                                    image: const AssetImage(
                                      ' ',
                                    ),
                                  ),
                                ),
                                child: Stack(
                                  children: [
                                    Positioned(
                                      left: 11,
                                      top: 63,
                                      child: Align(
                                        child: SizedBox(
                                          width: 45,
                                          height: 45,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(22.5),
                                              border: Border.all(
                                                  color:
                                                      const Color(0xffffffff)),
                                              image: const DecorationImage(
                                                fit: BoxFit.cover,
                                                image: const AssetImage(
                                                  ' ',
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 35,
                                      top: 63,
                                      child: Align(
                                        child: SizedBox(
                                          width: 45,
                                          height: 45,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(22.5),
                                              border: Border.all(
                                                  color:
                                                      const Color(0xffffffff)),
                                              image: const DecorationImage(
                                                fit: BoxFit.cover,
                                                image: AssetImage(
                                                  '',
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    margin:
                                        const EdgeInsets.fromLTRB(0, 1, 22, 0),
                                    child: Text(
                                      'Posted on 10.02.2022',
                                      style: GoogleFonts.raleway(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        height: 1.175,
                                        color: const Color(0xff2c215f),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin:
                                        const EdgeInsets.fromLTRB(0, 1, 0, 0),
                                    child: Text(
                                      '1000 People filled this form',
                                      style: GoogleFonts.raleway(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        height: 1.175,
                                        color: const Color(0xff2c215f),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}



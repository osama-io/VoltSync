import 'package:baely/core/constants/constants.dart';
import 'package:baely/core/widgets/google_button.dart';
import 'package:baely/core/widgets/heading_widget.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import '../../../core/widgets/card_explore.dart';
import '../../../core/widgets/deactivate_button.dart';
import '../../../core/widgets/help_support_button.dart';
import '../../../core/widgets/timeperiod_dropdown.dart';
import '../../../core/widgets/view_all_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0),
          child: SizedBox(
            height: 100.h,
            width: 100.w,
            child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// Couple Avatars
                  Expanded(
                      flex: 2,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 150,
                            height: 125,
                            child: Stack(
                              children: [
                                SizedBox(
                                  width: 120,
                                  height: 120,
                                  child: Container(
                                    height: 20,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(60),
                                      border: Border.all(
                                          width: 8,
                                          color: const Color(0xfffe4d55)),
                                      image: const DecorationImage(
                                        fit: BoxFit.cover,
                                        image: NetworkImage(
                                          'https://pixlr.com/studio/template/6264364c-b8cc-4f4f-92d8-28c69a2b756w/thumbnail.webp',
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 80,
                                  top: 60,
                                  child: SizedBox(
                                    width: 64,
                                    height: 64,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(32),
                                        border: Border.all(
                                            width: 5, color: const Color(0xff5e0688)),
                                        image: const DecorationImage(
                                          fit: BoxFit.cover,
                                          image: NetworkImage(
                                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTtdRE0i2XbC4agjg7e7RY6PECIramxIa1OlF9rBv-I4tRNeNt4q9speAFNcNBCAbTvMfM&usqp=CAU',
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const HeadingWidget(title: "Phil Foden"),
                          Text(
                            "Added on 10-10-2022",
                            style: kTextStyle,
                          )
                        ],
                      )),

                  /// Tabs
                  ///
                  Expanded(
                      flex: 5,
                      child: Column(
                        children: [
                          ///Tabs
                          DefaultTabController(
                            length: 3,
                            initialIndex: 0,
                            child: TabBar(
                              indicatorWeight: 3,
                              controller: _tabController,
                              labelColor: kPrimaryColor,
                              unselectedLabelColor: Colors.black,
                              enableFeedback: true,
                              indicatorColor: kAccentColor,
                              tabs: const <Widget>[
                                Tab(
                                  text: 'Your Account',
                                ),
                                Tab(
                                  text: 'Your Activity',
                                ),
                                Tab(
                                  text: 'Compare',
                                ),
                              ],
                            ),
                          ),

                          /// Tab View body
                          Container(
                            margin: const EdgeInsets.only(top: 10),
                            height: MediaQuery.of(context).size.height * .50,
                            color: kBackgroundColor,
                            // width: MediaQuery.of(context).size.width,

                            child: TabBarView(
                              controller: _tabController,
                              children: <Widget>[
                                ///First Tab (Your  Account)
                                Container(
                                  color: Colors.white,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12.0, vertical: 12),
                                    child: Column(
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(10.0)),
                                              border: Border.all(
                                                  color: kPrimaryColor,
                                                  width: 2.0)),
                                          child: ListTile(
                                            title: Text(
                                              "Eden Hazard",
                                              style: kTextStyle.copyWith(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            trailing: const Icon(Icons.edit,
                                                color: Colors.black),
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        Container(
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(10.0)),
                                              border: Border.all(
                                                  color: kPrimaryColor,
                                                  width: 2.0)),
                                          child: ListTile(
                                            title: Text(
                                              "Eden@mail.com",
                                              style: kTextStyle.copyWith(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            trailing: const Icon(Icons.edit,
                                                color: Colors.black),
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        Container(
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(10.0)),
                                              border: Border.all(
                                                  color: kPrimaryColor,
                                                  width: 2.0)),
                                          child: ListTile(
                                            title: Text(
                                              "28 Oct 1991",
                                              style: kTextStyle.copyWith(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            trailing: const Icon(Icons.edit,
                                                color: Colors.black),
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        Container(
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(10.0)),
                                              border: Border.all(
                                                  color: kPrimaryColor,
                                                  width: 2.0)),
                                          child: ListTile(
                                            title: Text(
                                              "************************",
                                              style: kTextStyle.copyWith(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            trailing: const Icon(Icons.edit,
                                                color: Colors.black),
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        const HelpSupportButton(),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        const DeactivateButton(),
                                      ],
                                    ),
                                  ),
                                ),

                                /// Second Tab (Your Activity)
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 0.0, vertical: 12),
                                  child: Column(
                                    children:   const [
                                      DurationDropDown()


                                    ],
                                  ),
                                ),

                                /// 3rd Tab
                                Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 0.0, vertical: 12),
                                      child: Column(
                                        children: [
                                          /// your activities card
                                          Container(
                                            height: 25.h,
                                            width: 90.h,
                                            color:
                                                kPrimaryColor.withOpacity(0.1),
                                            child: Padding(
                                              padding: const EdgeInsets.fromLTRB(
                                                  10.0, 12, 0, 12),
                                              child: Column(
                                                children: [
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: const [
                                                        HeadingWidget(
                                                            title:
                                                                "Your Activities"),
                                                        ViewAllButton(
                                                            label: "View All")
                                                      ],
                                                    ),
                                                  ),
                                                  Flexible(
                                                    child: ListView(
                                                      scrollDirection:
                                                          Axis.horizontal,
                                                      children: const [
                                                        Padding(
                                                          padding:
                                                              EdgeInsets.all(
                                                                  8.0),
                                                          child: ExploreCard(
                                                              width: 80,
                                                              type:
                                                                  "Play A Game",
                                                              title:
                                                                  "Guess the Movie",
                                                              subtext:
                                                                  "% items added",
                                                              description:
                                                                  "1000 People filled this form",
                                                              imageUrl:
                                                                  "https://play-lh.googleusercontent.com/UCX9Flf-_wmF4wlapaeWPwB_QhAos1Mxbdy2-Vl2gmxgGvmU1H8Z0Y7OhXb5eTb3ztJK",
                                                              buttonLabel:
                                                                  "Complete the Quiz"),
                                                        ),
                                                        Padding(
                                                          padding:
                                                              EdgeInsets.all(
                                                                  8.0),
                                                          child: ExploreCard(
                                                              width: 80,
                                                              type:
                                                                  "Question Pack",
                                                              title:
                                                                  "You blink, you lose",
                                                              subtext:
                                                                  "% items added",
                                                              description:
                                                                  "1000 People filled this form",
                                                              imageUrl:
                                                                  "https://wallpaperaccess.com/full/6726287.jpg",
                                                              buttonLabel:
                                                                  "Complete the Quiz"),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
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
                      )),
                ]),
          ),
        ),
      ),
    );
  }
}

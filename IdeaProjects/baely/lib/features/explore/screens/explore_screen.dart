import 'package:baely/core/constants/constants.dart';
import 'package:baely/core/widgets/view_all_button.dart';
import 'package:flutter/material.dart';
 import 'package:sizer/sizer.dart';

 import '../../../core/widgets/card_explore.dart';
import '../../../core/widgets/custom_search.dart';
import '../../../core/widgets/heading_widget.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen>
    with TickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: kBackgroundColor,
        leading: const Icon(
          Icons.arrow_back,
          color: kTextColorMain,
        ),
        title: const HeadingWidget(
          title: 'Explore',
        ),
        centerTitle: false,
        actions: [
          // Navigate to the Search Screen
          IconButton(
              onPressed: () => Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => const SearchPage())),
              icon: const Icon(
                Icons.search,
                color: kTextColorMain,
              ))
        ],
      ),
      body: ListView(
        children: [
          /// TabController
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: kPrimaryColor.withOpacity(0.1),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: const Offset(0, 1), // changes position of shadow
                    ),
                  ],
                  borderRadius: BorderRadius.circular(10),
                ),
                width: 90.w,
                child: DefaultTabController(
                  length: 2,
                  initialIndex: 0,
                  child: TabBar(
                    controller: _tabController,
                    labelColor: kWhiteColor,
                    unselectedLabelColor: kPrimaryColor,
                    enableFeedback: true,
                    indicator: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        // Creates border
                        color: kAccentColor),
                    tabs: const <Widget>[
                      Tab(
                        text: 'Discover',
                      ),
                      Tab(
                        text: 'Saved/Incomplete',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          /// Tab View body
          Container(
            margin: const EdgeInsets.only(top: 10),
            height: MediaQuery.of(context).size.height * .80,
            color: kBackgroundColor,
            // width: MediaQuery.of(context).size.width,

            child: TabBarView(
              controller: _tabController,
              children: <Widget>[
                ///First Tab (Discover)
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12.0, vertical: 12),
                  child: Column(
                    children: [
                      /// Heading ( Explore from the collection)
                      Row(
                        children: const [
                          HeadingWidget(title: "Explore from our Collection!"),
                        ],
                      ),

                      /// choice chip
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Container(
                              alignment: Alignment.topCenter,
                              child: FilterChip(
                                backgroundColor: Colors.white,
                                disabledColor: Colors.white,
                                selectedColor: kTextColorMain,
                                label: Text("Question Pack", style: kTextStyle),
                                selected: false,
                                onSelected: (bool value) {},
                              )),
                          Container(
                              alignment: Alignment.topCenter,
                              child: FilterChip(
                                backgroundColor: Colors.white,
                                disabledColor: Colors.white,
                                selectedColor: kTextColorMain,
                                label: Text("Bucket List", style: kTextStyle),
                                selected: false,
                                onSelected: (bool value) {},
                              )),
                          Container(
                              alignment: Alignment.topCenter,
                              child: FilterChip(
                                backgroundColor: Colors.white,
                                disabledColor: Colors.white,
                                selectedColor: kTextColorMain,
                                label: Text("Game", style: kTextStyle),
                                selected: false,
                                onSelected: (bool value) {},
                              )),
                          Container(
                              alignment: Alignment.topCenter,
                              child: FilterChip(
                                backgroundColor: Colors.white,
                                disabledColor: Colors.white,
                                selectedColor: kTextColorMain,
                                label: Text("Memories", style: kTextStyle),
                                selected: false,
                                onSelected: (bool value) {},
                              )),
                        ],
                      ),

                      /// Card
                      const ExploreCard(
                          type: "Question Pack",
                          title: "Make or Break",
                          subtext: "% items added",
                          description: "1000 People filled this form",
                          imageUrl:
                              "https://png.pngtree.com/thumb_back/fw800/background/20220117/pngtree-rainbow-and-love-wallpaper-pastel-colors-image_983123.jpg",
                          buttonLabel: "Complete the Quiz"),
                      SizedBox(
                        height: 10,
                      ),
                      const ExploreCard(
                          type: "Play A Game",
                          title: "Truth or Dare",
                          subtext: "3 Rounds",
                          description: "1000 People filled this form",
                          imageUrl:
                              "https://w0.peakpx.com/wallpaper/29/3/HD-wallpaper-sunset-abstractions-love-pastel-pastel-colors-patterns-red-sun-sundown-yellow.jpg",
                          buttonLabel: "Play Game"),
                      SizedBox(
                        height: 10,
                      ),
                      const ExploreCard(
                          type: "Bucketlist",
                          title: "Movies to Watch",
                          subtext: "add items together",
                          description: "1000 People filled this form",
                          imageUrl:
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMfqg5JWhNDKjs-h2C1agpqo-E-RyMpZ3iyw&usqp=CAU",
                          buttonLabel: "Start the List"),
                    ],
                  ),
                ),

                /// Second Tab (Saved/Incomplete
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
                            color: kPrimaryColor.withOpacity(0.1),
                            child: Padding(
                              padding:   EdgeInsets.fromLTRB(10.0, 12,0,12),
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: const [
                                        HeadingWidget(title: "Your Activities"),
                                        ViewAllButton(label: "View All")
                                      ],
                                    ),
                                  ),
                                  Flexible(
                                    child: ListView(
                                      scrollDirection: Axis.horizontal,
                                      children:   const [

                                        Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: ExploreCard(
                                            width: 80,
                                              type: "Play A Game",
                                              title: "Guess the Movie",
                                              subtext: "% items added",
                                              description:
                                                  "1000 People filled this form",
                                              imageUrl:
                                                  "https://play-lh.googleusercontent.com/UCX9Flf-_wmF4wlapaeWPwB_QhAos1Mxbdy2-Vl2gmxgGvmU1H8Z0Y7OhXb5eTb3ztJK",
                                              buttonLabel: "Complete the Quiz"),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: ExploreCard(
                                            width: 80,
                                              type: "Question Pack",
                                              title: "You blink, you lose",
                                              subtext: "% items added",
                                              description:
                                                  "1000 People filled this form",
                                              imageUrl:
                                                  "https://wallpaperaccess.com/full/6726287.jpg",
                                              buttonLabel: "Complete the Quiz"),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              children: [
                                const HeadingWidget(title: "Your Saved Activities"),
                              ],
                            ),
                          ),
                          /// choice chip
                          Padding(
                            padding: const EdgeInsets.only(left: 12.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Container(
                                    alignment: Alignment.topCenter,
                                    child: FilterChip(
                                      backgroundColor: kPrimaryColor,
                                      disabledColor: Colors.white,
                                      selectedColor: kTextColorMain,
                                      label: Text("Question Pack",
                                          style: kTextStyle.copyWith(color: kWhiteColor)),
                                      selected: false,
                                      onSelected: (bool value) {},
                                    )),
                                Container(
                                    alignment: Alignment.topCenter,
                                    child: FilterChip(
                                      backgroundColor: Colors.white,
                                      disabledColor: Colors.white,
                                      selectedColor: kTextColorMain,
                                      label:
                                          Text("Bucket List", style: kTextStyle),
                                      selected: false,
                                      onSelected: (bool value) {},
                                    )),
                                Container(
                                    alignment: Alignment.topCenter,
                                    child: FilterChip(
                                      backgroundColor: Colors.white,
                                      disabledColor: Colors.white,
                                      selectedColor: kTextColorMain,
                                      label: Text("Game", style: kTextStyle),
                                      selected: false,
                                      onSelected: (bool value) {},
                                    )),
                                Container(
                                    alignment: Alignment.topCenter,
                                    child: FilterChip(
                                      backgroundColor: Colors.white,
                                      disabledColor: Colors.white,
                                      selectedColor: kTextColorMain,
                                      label: Text("Memories", style: kTextStyle),
                                      selected: false,
                                      onSelected: (bool value) {},
                                    )),
                              ],
                            ),
                          ),

                          /// Card
                          const ExploreCard(
                              type: "Question Pack",
                              title: "Truth and Lie",
                              subtext: "% items added",
                              description: "1000 People filled this form",
                              imageUrl:
                                  "https://wallpapercave.com/wp/wp6112665.jpg",
                              buttonLabel: "Complete the Quiz"),
                          const SizedBox(height: 10,),
                          const ExploreCard(
                              type: "Question Pack",
                              title: "Face don't Lie",
                              subtext: "% items added",
                              description: "1000 People filled this form",
                              imageUrl:
                                  "https://i.pinimg.com/736x/f8/7c/b4/f87cb490d88c56ee504446330d608542.jpg",
                              buttonLabel: "Complete the Quiz"),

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
    );
  }
}

import 'package:baely/core/constants/constants.dart';
import 'package:flutter/material.dart';

import '../home/screens/home_screen.dart';

class AppRoot extends StatefulWidget {
  const AppRoot({Key? key}) : super(key: key);

  @override
  _AppRootState createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  int _currentIndex = 0;
  PageController? _pageController;


  @override
  void initState() {
    super.initState();
    _pageController = PageController();


  }

  @override
  void dispose() {
    _pageController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: getBody(),
      bottomNavigationBar: getBottomNabBar(),
    );
  }

  Widget getBody() {
    return SizedBox.expand(
      child: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() => _currentIndex = index);
        },
        children:   <Widget>[
          HomeScreen(),
          Container(),
          Container(),
          Container(),
          Container(),


        ],
      ),
    );
  }

  Widget getBottomNabBar() {
    List items = [
      Icons.home,
      Icons.home,
      Icons.home,
      Icons.home,
      Icons.home,
    ];
    return Container(
      height: 90,
      width: double.infinity,
      decoration: BoxDecoration(
        color: kWhiteColor,
        border:
        Border(top: BorderSide(width: 1, color: Colors.black.withOpacity(0.06))),
      ),
      child: Padding(
        padding:
        const EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(items.length, (index) {
            return InkWell(
              onTap: () {
                setState(() {
                  _currentIndex = index;
                  _pageController?.jumpToPage(index);
                });
              },
              child: Column(
                children: [
                  Icon(
                    items[index],
                    size: 28,
                    color: _currentIndex == index ? kAccentColor : Colors.black,
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  _currentIndex == index
                      ? Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                        color: kAccentColor, shape: BoxShape.circle),
                  )
                      : Container()
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}

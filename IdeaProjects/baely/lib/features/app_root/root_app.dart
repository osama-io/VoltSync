import 'package:baely/features/explore/screens/explore_screen.dart';
import 'package:baely/features/home/screens/home_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';

import '../../core/constants/constants.dart';
import '../../core/widgets/appbar.dart';
import '../profile/screens/profile_screen.dart';

class AppRoot extends StatefulWidget {
  const AppRoot({Key? key}) : super(key: key);

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> with SingleTickerProviderStateMixin {
  late Animation<double> _animation;
  late AnimationController _animationController;

  final List<Widget> _tabs = [
    const HomeScreen(),
    const ExploreScreen(),
    Container(),
    const ProfileScreen(),
  ];

  @override
  void initState() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );

    final curvedAnimation =
        CurvedAnimation(curve: Curves.easeInOut, parent: _animationController);
    _animation = Tween<double>(begin: 0, end: 1).animate(curvedAnimation);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Scaffold(
        // appBar:   const PreferredSize(
        //   preferredSize: Size.fromHeight(80),
        //   child: CustomAppBar(),
        // ),
        body: CupertinoTabScaffold(
            tabBar: CupertinoTabBar(
              backgroundColor: kWhiteColor,
              activeColor: kPrimaryColor,
              inactiveColor: kTextColorMain,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.search_rounded),
                  label: "Explore",
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.smiley),
                  label: "Activity",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.account_circle),
                  label: "Profile",
                ),
              ],
            ),
            tabBuilder: (BuildContext context, index) {
              return _tabs[index];
            }),
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 50.0),
          child: FloatingActionButton(
            onPressed: () {
              // showModalBottomSheet(
              //     isDismissible: true,
              //     context: context,
              //     isScrollControlled: true,
              //     backgroundColor: Colors.transparent,
              //     builder: (context) {
              //       controllerApi.couple.value.coupleActionList
              //           .forEach((element) {
              //         element.isSelected = false;
              //       });
              //       return LoveBottomSheet();
              //     });
              // // Add your onPressed code here!
            },
            backgroundColor: kAccentColor,
            child: SvgPicture.asset("assets/heart_icon.svg"),
          ),
        ),
        //floatingActionButtonLocation: FloatingActionButtonLocation.centerTop,
      ),
    );
  }
}

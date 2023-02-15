import 'package:baely/core/widgets/view_all_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../constants/constants.dart';
import 'card_button.dart';
import 'heading_widget.dart';

class ExploreCard extends StatelessWidget {
  final String type;
  final String title;
  final String subtext;
  final String description;
  final String buttonLabel;
  final String imageUrl;
  final double? width;
  const ExploreCard({
    Key? key,this.width = 90, required this.type, required this.title, required this.subtext, required this.description, required this.imageUrl, required this.buttonLabel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10)),
      height: 18.h,
      width: width?.w,
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(10),
                    image:   DecorationImage(
                        image: NetworkImage(
                            imageUrl),
                        fit: BoxFit.cover)),
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10)),
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceAround,
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children:   [
                          ViewAllButton(label: type),
                          Icon(Icons.star_border,
                              color: kPrimaryColor, size: 30)
                        ],
                      ),
                        HeadingWidget(
                          title: title),
                      Text(
                        subtext,
                        style: GoogleFonts.raleway(
                          fontSize: 13,
                          fontWeight: FontWeight.w300,
                          height: 1.175,
                          color: const Color(0xff2c215f),
                        ),
                      ),
                      Text(
                        description,
                        style: GoogleFonts.raleway(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          height: 1.175,
                          color: const Color(0xff2c215f),
                        ),
                      ),
                      CardButton(
                        label: buttonLabel,
                      )
                    ],
                  )),
            ),
          ),
        ],
      ),
    );
  }
}
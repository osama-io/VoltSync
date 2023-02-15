import 'package:baely/core/constants/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
          leading: IconButton(
            icon:   Icon(Icons.arrow_back,color: kTextColorMain,),
            onPressed: () {
              Navigator.pop(context);

              /* Clear the search field */
            },
          ),
        backgroundColor: kBackgroundColor,
        // The search area here
          title: Container(
            width: double.infinity,
            height: 40,
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(5)),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: TextField(
                  decoration: InputDecoration(

                      suffixIcon: IconButton(
                        icon:   Icon(Icons.clear,color: kTextColorMain,),
                        onPressed: () {

                          /* Clear the search field */
                        },
                      ),
                      hintText: 'Search...',
                      border: InputBorder.none),
                ),
              ),
            ),
          )),

    );
  }
}
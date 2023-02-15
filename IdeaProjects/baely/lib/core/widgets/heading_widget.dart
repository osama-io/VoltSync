import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class HeadingWidget extends StatelessWidget {

  final String? italicWord;
  final String title;
  const HeadingWidget({
    Key? key,
    this.italicWord =" " ,
    required this.title,


  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: GoogleFonts.raleway(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          height: 1.175,
          color: const Color(0xff2c215f),
        ),
        children: [
            TextSpan(
            text: italicWord,
          ),
          TextSpan(
            text: title,
            style: GoogleFonts.raleway(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              height: 1.175,
              color: Color(0xff2c215f),
            ),
          ),
        ],
      ),
    );
  }
}
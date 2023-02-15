import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class CardTitle extends StatelessWidget {
  final String title;
  const CardTitle({
    Key? key,
    required this.title
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: GoogleFonts.raleway(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        height: 1.175,
        color: Color(0xff2c215f),
      ),
    );
  }
}
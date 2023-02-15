import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class CardButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String label;
  final Color? bgColor;

  const CardButton({
    Key? key,
    this.onPressed,
    required this.label,
    this.bgColor = const Color(0xff5f0688),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 28,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Center(
        child: Text(
          label,
          style: GoogleFonts.raleway(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 1.175,
            color: Color(0xffffffff),
          ),
        ),
      ),
    );
  }
}

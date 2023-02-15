import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class ViewAllButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  const ViewAllButton({Key? key, required this.label, this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 100,
        height: 24,
        decoration: BoxDecoration(
          color: const Color(0x0f5f0688),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.raleway(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              height: 1.175,
              color: Color(0xff5f0688),
            ),
          ),
        ),
      ),
    );
  }
}

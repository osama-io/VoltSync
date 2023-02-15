import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/constants.dart';

class TextInputField extends StatelessWidget {
  final String headerText;
  final String hintText;
  final Function? validator;
  final bool obscureText;
  Icon? icon;
  Color? fillColor ;

  final TextEditingController controller;

  TextInputField({
    Key? key,
    required this.headerText,
    required this.hintText,
    this.validator,
    this.icon,
    this.fillColor,
    required this.controller, required this.obscureText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 9.0),
          child: Text(headerText,
              style:   GoogleFonts.raleway(
                  fontSize: 14,
                  color: kTextColorMain,
                  fontWeight: FontWeight.w400)),
        ),
        TextFormField(

          style:   GoogleFonts.raleway(
              fontSize: 16, color: kTextColorMain, fontWeight: FontWeight.w500),
          controller: controller,
          obscureText: obscureText,



          // validator: validateName,
          decoration: InputDecoration(
            suffixIcon: icon,
            hintText: hintText,
            hintStyle:   GoogleFonts.raleway(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: kTextColorMain,
                fontWeight: FontWeight.w400),
            fillColor: fillColor,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(7),
              borderSide: const BorderSide(
                width: 0,
                style: BorderStyle.none,
              ),
            ),
            contentPadding: const EdgeInsets.all(16),
          ),
        ),
      ],
    );
  }
}

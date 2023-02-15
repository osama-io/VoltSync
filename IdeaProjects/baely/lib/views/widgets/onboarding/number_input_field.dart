import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/constants.dart';

class NumberInputField extends StatelessWidget {
  final String headerText;
  final String hintText;
  final Function? validator;
  Color? fillColor = Colors.white;
  final TextEditingController controller;

  NumberInputField({
    Key? key,
    required this.headerText,
    required this.hintText,
    this.validator,
    required this.controller,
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
                  fontSize: 16,
                  color: kTextColorMain,
                  fontWeight: FontWeight.w700)),
        ),
        TextFormField(
          style:   GoogleFonts.raleway(
              fontSize: 16, color: kTextColorMain, fontWeight: FontWeight.w500),
          controller: controller,
          // validator: validateName,

          decoration: InputDecoration(
            suffixIcon: Container(
              width: 70,
              height: 40,
              decoration: BoxDecoration(
                  color: Colors.redAccent,
                borderRadius: BorderRadius.circular(10)
              ),
              margin: EdgeInsets.all(10),

              child: IconButton(
                icon: Icon(Icons.send,color: kWhiteColor,),
                onPressed: () {},
              ),
            ),
            hintText: hintText,
            hintStyle:   GoogleFonts.raleway(
                fontSize: 14,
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

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const kTextColorMain = Color(0xff2C215F);
const kPrimaryButtonColor = Color(0xff5F0688);


const kPrimaryColor = Color(0xff5F0688);
const kAccentColor = Color(0xffFE4D55);
const kBackgroundColor = Color(0xffF7F3F9);
const kWhiteColor = Colors.white;


TextStyle kTextStyle =   GoogleFonts.raleway(
    fontSize: 14, color: kTextColorMain, fontWeight: FontWeight.w400);

TextStyle kButtonTextStyle = kTextStyle.copyWith(
  fontWeight: FontWeight.w500,
  fontSize: 16,
  color: Colors.white,
);

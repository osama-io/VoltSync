

import 'package:baely/views/widgets/onboarding/text_form_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/constants.dart';
import '../widgets/onboarding/button.dart';
import '../widgets/onboarding/number_input_field.dart';
import '../widgets/onboarding/skip_button.dart';

class PairingView extends StatelessWidget {
  PairingView({Key? key}) : super(key: key);

  final TextEditingController _codeController = TextEditingController();




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: Column(
        children: [
          /// Greetings
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 40, 16, 0),
              child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Baely",
                        style:  GoogleFonts.raleway(
                            color: kTextColorMain,
                            fontSize: 24,
                            fontWeight: FontWeight.w400),
                      ),
                      Text(
                        "Help",
                        style:   GoogleFonts.raleway(
                            color: kTextColorMain,
                            fontSize: 16,
                            fontWeight: FontWeight.w400),
                      ),


                    ],
                  ),
                  const SizedBox(height: 20,),
                  SvgPicture.asset("assets/hey.svg"),
                  const SizedBox(height: 20,),
                  ///Signup heading
                  Text(
                    "Hey! Jhon",
                    style:   GoogleFonts.raleway(
                        color: kTextColorMain,
                        fontSize: 40,
                        fontWeight: FontWeight.w700),
                  ),
                  /// Password Validations Text
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6.0),
                    child: Text(
                      'Happy to see you put effort into your relationship! Lets add your partner too so we can get you started with the baely!',
                      style: kTextStyle.copyWith(
                        fontSize: 14,
                        fontStyle: FontStyle.italic
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// Code Fields
          Expanded(
              flex: 4,
              child: Padding(
                padding:   EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const SizedBox(height: 20,),
                    NumberInputField(hintText: 'Enter Code Here', headerText: 'Have the code?', controller: _codeController ,)
                    ,Text("or,",style:   GoogleFonts.raleway(
                        fontSize: 20, color: kTextColorMain, fontWeight: FontWeight.w700)),

                    Container(

                      padding: EdgeInsets.all(10) ,
                      
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(7)
                      ),
                      height: 60,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("907504",  style:   GoogleFonts.raleway(
                              fontSize: 20, color: kTextColorMain, fontWeight: FontWeight.w700)),
                          Row(
                            children: [
                              Icon(Icons.copy_rounded,color: kTextColorMain,),
                              Icon(Icons.share_rounded,color: kTextColorMain,),
                            ],

                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40.0, vertical: 10),
                      child: Text(
                        'Cannot figure it out? Click here for Help',
                        style: kTextStyle.copyWith(
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),


                  ],
                ),
              )),
          ///   Buttons
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40.0, vertical: 10),
                    child: Text(
                      'You can skip this and add your partner later ',
                      style: kTextStyle.copyWith(
                        fontSize: 12,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SkipButton(),
                    Button(
                    buttonColor: kPrimaryButtonColor,
                    text: "Continue",
                    icon: Icons.arrow_forward,
                    onTap: (){},
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

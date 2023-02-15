import 'package:baely/services/firebase_auth_methods.dart';
import 'package:baely/features/auth/screens/login_with_email_screen.dart';
import 'package:baely/features/auth/screens/sign_up_screen.dart';
import 'package:baely/views/widgets/onboarding/text_form_field_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/constants.dart';
 import '../../../core/widgets/google_button.dart';
import '../../../views/widgets/onboarding/button.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 100),
                    child: SvgPicture.asset("assets/login_art.svg"),
                  ),
                  Text(
                    "Create a Strong Connection with your partner",
                    style:   GoogleFonts.raleway(
                        fontSize: 40,
                        color: kTextColorMain,
                        fontWeight: FontWeight.w600),
                    textAlign: TextAlign.left,
                  ),
                  const Divider(
                    color: kTextColorMain,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16.0, 0, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const GoogleSignInButton(),
                        Button(
                        buttonColor: kPrimaryButtonColor,
                        text: "Sign in with Email",
                        icon: Icons.arrow_forward,
                          onTap: (){
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const LoginWithEmailScreen()),
                            );
                          },
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) =>   SignUpView()),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 16.0),
                          child: Text(
                            'Does not have account? Signup here',
                            style: kTextStyle.copyWith(
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: Text(
                            'Help & Support',
                            style: kTextStyle,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 0.0),
                        child: Text(
                          'Version 00.00',
                          style: kTextStyle,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

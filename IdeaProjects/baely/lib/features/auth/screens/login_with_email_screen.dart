import 'package:baely/services/firebase_auth_methods.dart';
import 'package:baely/views/widgets/onboarding/text_form_field_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/constants/constants.dart';
import '../../../views/widgets/onboarding/button.dart';

class LoginWithEmailScreen extends StatefulWidget {
  const LoginWithEmailScreen({Key? key}) : super(key: key);

  @override
  State<LoginWithEmailScreen> createState() => _LoginWithEmailScreenState();
}

class _LoginWithEmailScreenState extends State<LoginWithEmailScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  void loginUser() async {
    FirebaseAuthMethods(FirebaseAuth.instance).loginWithEmail(
      email: _emailController.text,
      password: _passwordController.text,
      context: context,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ///
          Expanded(
              child: Container(
            color: Colors.white,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 63, 16, 0),
                  child: Row(
                    children: [
                      Text(
                        "Baely",
                        style:  GoogleFonts.raleway(
                            color: kTextColorMain,
                            fontSize: 48,
                            fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                ),
                SvgPicture.asset("assets/login_art.svg"),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24.0, 20, 24, 0),
                  child: Text(
                    "Create a Strong Connection with your partner",
                    style:   GoogleFonts.raleway(
                        fontSize: 20,
                        color: kTextColorMain,
                        fontWeight: FontWeight.w700),
                    textAlign: TextAlign.center,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 5),
                  child: Divider(
                    color: kTextColorMain,
                  ),
                ),
              ],
            ),
          )),

          Expanded(
            child: Container(
              color: Colors.white,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16.0, 0, 16, 16),
                    child: Form(
                      // key: key,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TextInputField(

                            controller: _emailController,
                            headerText: 'Email Address',
                            hintText: 'jhon@mail.com',
                            obscureText: false,
                          ),
                          TextInputField(
                            controller: _passwordController,
                            headerText: 'Enter Password',
                            hintText: 'Type Password', obscureText: true,
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {},
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 16.0),
                                  child: Text(
                                    'Forget Password',
                                    style: kTextStyle.copyWith(
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Button(
                            buttonColor: kPrimaryButtonColor,
                            text: "Sign In",
                            icon: Icons.arrow_forward,
                            onTap: () {
                              loginUser();
                            },
                          ),
                          GestureDetector(
                            onTap: () {},
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 16.0),
                              child: Text(
                                'Help & Support',
                                style: kTextStyle,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16.0),
                            child: Text(
                              'Version 00.00',
                              style: kTextStyle,
                            ),
                          ),
                        ],
                      ),
                    ),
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

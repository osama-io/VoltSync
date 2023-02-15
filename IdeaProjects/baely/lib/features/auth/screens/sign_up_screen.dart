import 'package:baely/views/widgets/onboarding/text_form_field_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/constants.dart';
import '../../../services/firebase_auth_methods.dart';
import '../../../views/widgets/onboarding/button.dart';

import 'package:intl/intl.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({Key? key}) : super(key: key);

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final TextEditingController _nameController = TextEditingController();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _dateOfBirthController = TextEditingController();

  DateTime selectedDate = DateTime.now();

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _dateOfBirthController.dispose();
  }

  void signUpUser() async {
    FirebaseAuthMethods(FirebaseAuth.instance).signUpWithEmail(
      email: _emailController.text,
      password: _passwordController.text,
      context: context,
      dateOfBirth: selectedDate.toString().substring(0, 10), name: _nameController.text,
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(2015, 8),
        lastDate: DateTime(2101));
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: Column(
        children: [
          /// Title Heading
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  "Baely",
                  style:  GoogleFonts.raleway(
                      color: kTextColorMain,
                      fontSize: 48,
                      fontWeight: FontWeight.w400),
                ),
              ),
            ),
          ),

          /// Form
          Expanded(
              flex: 7,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Form(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          ///Signup heading
                          Row(
                            children: [
                              Text(
                                "Sign Up",
                                style:   GoogleFonts.raleway(
                                    color: kTextColorMain,
                                    fontSize: 40,
                                    fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),

                          /// full name
                          TextInputField(
                            controller: _nameController,
                            headerText: 'Full Name',
                            hintText: 'Your Full Name',
                            obscureText: false,
                          ),

                          /// Email Address
                          TextInputField(
                            controller: _emailController,
                            headerText: 'Email Address',
                            hintText: 'jhon@mail.com',
                            obscureText: false,
                          ),

                          /// Set Password
                          TextInputField(
                            controller: _passwordController,
                            headerText: 'Set Password',
                            hintText: 'Type Password',
                            obscureText: true,
                          ),

                          /// Password Validations Text
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6.0),
                            child: Text(
                              'Password should contain one Upper Case and a numeric',
                              style: kTextStyle.copyWith(
                                fontSize: 12,
                              ),
                            ),
                          ),

                          /// Date of Birth
                          GestureDetector(
                            onTap: () {
                              _selectDate(context);
                            },
                            child: Container(
                              height: 50,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.0),
                                color: Colors.grey.withOpacity(0.1),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(15.0),
                                child: Text(
                                  selectedDate.toString().substring(0, 10),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )),

          /// Continue Button
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40.0, vertical: 10),
                    child: Text(
                      'Clicking on continue means you are agreeing with the terms and conditions',
                      style: kTextStyle.copyWith(
                        fontSize: 12,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Button(
                    buttonColor: kPrimaryButtonColor,
                    text: "Continue",
                    icon: Icons.arrow_forward,
                    onTap: () {
                      signUpUser();
                    },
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

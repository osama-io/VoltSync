
import 'package:baely/features/home/screens/home_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../models/user_model.dart';
import '../utils/show_snackbar.dart';


class FirebaseAuthMethods {
  final FirebaseAuth _auth;

  FirebaseAuthMethods(this._auth);

  User get user => _auth.currentUser!;

  // EMAIL SIGN UP
  Future<void> signUpWithEmail(
      {required String email,
      required String password,
      required String name,

        required String dateOfBirth,

      required BuildContext context}) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      UserModel userModel;
      userModel = UserModel(
          uid: _auth.currentUser!.uid,
          name:  name ,
          email: email,
          dateOfBirth: dateOfBirth);

      await FirebaseFirestore.instance
          .collection('users')
          .doc(_auth.currentUser!.uid)
          .set((userModel.toMap()));

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );



    } on FirebaseAuthException catch (e) {
      // if you want to display your own custom error message
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
      showSnackBar(
          context, e.message!); // Displaying the usual firebase error message
    }
  }

  // EMAIL LOGIN
  Future<void> loginWithEmail({
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );

    } on FirebaseAuthException catch (e) {
      showSnackBar(
          context, e.message.toString()); // Displaying the error message
    }
  }

  // EMAIL VERIFICATION
  Future<void> sendEmailVerification(BuildContext context) async {
    try {
      _auth.currentUser!.sendEmailVerification();
      showSnackBar(context, 'Email verification sent!');
    } on FirebaseAuthException catch (e) {
      showSnackBar(context, e.message!); // Display error message
    }
  }



  // void saveUserDataToFirebase({
  //   required String name,
  //   required String email,
  //   required String uid,
  //   required String dateOfBirth,
  // }) async {
  //   try {
  //     String uid = _auth.currentUser!.uid;
  //     String? email = _auth.currentUser?.email;
  //
  //     var user = UserModel(
  //       name: name,
  //       uid: uid,
  //       dateOfBirth: '',
  //       email: '',
  //     )






}

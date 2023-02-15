
import 'package:baely/features/auth/controller/auth_controller.dart';
import 'package:baely/firebase_options.dart';
import 'package:baely/features/auth/screens/login_with_email_screen.dart';
import 'package:baely/utils/error.dart';
import 'package:baely/utils/loader.dart';
import 'package:baely/features/home/screens/home_screen.dart';
import 'package:baely/views/screens/pairing_successful_view.dart';
import 'package:baely/views/screens/pairing_view.dart';
import 'package:baely/features/auth/screens/sign_up_screen.dart';
import 'package:baely/features/auth/screens/login_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sizer/sizer.dart';

import 'features/app_root/root_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Sizer(builder: (context, orientation, deviceType) {
      return const MaterialApp(
        debugShowCheckedModeBanner: false,
        // home: ref.watch(userDataAuthProvider).when(
        //       data: (user) {
        //         if (user == null) {
        //           // return the landing page
        //           return HomeScreen();
        //         }
        //         return const HomeScreen();
        //       },
        //       error: (err, trace) {
        //         return ErrorScreen(
        //           error: err.toString(),
        //         );
        //       },
        //       loading: () => const Loader(),
        //     ),
        home:  AppRoot(),
      );
    });
  }
}

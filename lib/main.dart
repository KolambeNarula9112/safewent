import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:softwent/auth/login.dart';
import 'package:softwent/styles/styles.dart';

import 'auth/get_started.dart';
import 'auth/logged_in.dart';
import 'constants/constants.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  static String phone = '';
  static String countryCode = '';
  static String name = '';
  static String bloodGroup = '';
  static String email = '';
  static String profilePic = '';
  static String token = '';
  static String userID = '';

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (context, orientation, screenType) => MaterialApp(
          title: 'SAFEWENT',
          theme: ThemeData(
            primarySwatch: Colors.green,
          ),
          home: const Splash()),
    );
  }
}

class Splash extends StatefulWidget {
  const Splash({Key? key}) : super(key: key);

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  Future<void> isLoggedIn() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    MyApp.token = _prefs.getString(Constants.token)!;
    MyApp.name = _prefs.getString(Constants.name)!;
    MyApp.countryCode = _prefs.getString(Constants.countryCode)!;
    MyApp.email = _prefs.getString(Constants.email)!;
    MyApp.profilePic = _prefs.getString(Constants.profilePic)!;
    MyApp.phone = _prefs.getString(Constants.phone)!;
    MyApp.userID = _prefs.getString(Constants.userID)!;
    MyApp.bloodGroup = _prefs.getString(Constants.bloodGroup)!;

    if (MyApp.token.isEmpty) {
      // ignore: use_build_context_synchronously
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => LoginPage()));
    } else {
      // ignore: use_build_context_synchronously
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => LoggedInScreen(
                    isNewUser: MyApp.name == 'Guest' || MyApp.name == '',
                  )));
    }
  }

  // void nextPage(BuildContext context) {
  //   Timer(const Duration(seconds: 3), () {
  //     Navigator.pushReplacement(
  //         context, MaterialPageRoute(builder: (context) => LoginPage()));
  //   });
  // }

  @override
  void initState() {
    isLoggedIn();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100.h,
      width: 100.w,
      decoration: const BoxDecoration(
        color: Color(0xff027031),
        // image: DecorationImage(
        //   image: AssetImage(
        //     'assets/images/bg.png',
        //   ),
        //   fit: BoxFit.fill,
        // ),
      ),
      alignment: Alignment.center,
      child: SizedBox(
        height: 75.w,
        width: 75.w,
        child: SvgPicture.asset(
          'assets/svg/splash.svg',
          height: 2.h,
          color: Colors.white,
        ),
        // child: Image.asset(
        //   'assets/images/logo.png',
        //   fit: BoxFit.fill,
        // ),
      ),
    );
  }
}

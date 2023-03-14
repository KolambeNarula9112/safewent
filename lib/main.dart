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

    if (_prefs.containsKey(Constants.token)){
      Constants.tokenVal = _prefs.getString(Constants.token)!;
    }
    if (_prefs.containsKey(Constants.name)){
      Constants.nameVal = _prefs.getString(Constants.name)!;
    }
    if (_prefs.containsKey(Constants.countryCode)){
      Constants.countryCodeVal = _prefs.getString(Constants.countryCode)!;
    }
    if (_prefs.containsKey(Constants.email)){
      Constants.emailVal = _prefs.getString(Constants.email)!;
    }
    if (_prefs.containsKey(Constants.bloodGroup)){
      Constants.bloodGroupVal = _prefs.getString(Constants.bloodGroup)!;
    }
    if (_prefs.containsKey(Constants.profilePic)){
      Constants.profilePicVal = _prefs.getString(Constants.profilePic)!;
    }
    if (_prefs.containsKey(Constants.phone)){
      Constants.phoneVal = _prefs.getString(Constants.phone)!;
    }
    if (_prefs.containsKey(Constants.userID)){
      Constants.userIDVal = _prefs.getString(Constants.userID)!;
    }

    if (Constants.tokenVal.isEmpty) {
      // ignore: use_build_context_synchronously
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => LoginPage()));
    } else {
      // ignore: use_build_context_synchronously
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => LoggedInScreen(
                    isNewUser: Constants.nameVal == 'Guest' || Constants.nameVal == '',
                  )
          )
      );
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
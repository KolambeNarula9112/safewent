import 'dart:async';

import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/auth/login.dart';
import 'package:softwent/styles/styles.dart';

import 'auth/get_started.dart';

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
          fontFamily: 'ManropeRegular'
        ),
        home: const Splash()
      ),
    );
  }
}


class Splash extends StatelessWidget {
  const Splash({Key? key}) : super(key: key);

  void nextPage(BuildContext context){
    Timer(const Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage()));
    });
  }


  @override
  Widget build(BuildContext context) {

    nextPage(context);

    return Container(
      height: 100.h,
      width: 100.w,
      decoration: const BoxDecoration(
        color: white,
        image: DecorationImage(
          image: AssetImage(
            'assets/images/bg.png',
          ),
          fit: BoxFit.fill,
        ),
      ),
      alignment: Alignment.center,
      child: SizedBox(
        height: 50.w,
        width: 50.w,
        child: Image.asset(
          'assets/images/logo.png',
          fit: BoxFit.fill,
        ),
      ),
    );
  }
}

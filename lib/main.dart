import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:softwent/api/firebase_api.dart';
import 'package:softwent/auth/login.dart';
import 'package:softwent/home/profile/changenotifier.dart';
import 'constants/constants.dart';
import 'firebase_options.dart';
import 'home/home.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
 
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  // if (message.data['type'] == "FollowUp") {}
  print('Handling a background message ${message.data}');
}

bool isFlutterLocalNotificationsInitialized = false;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
   await FirebaseApi().initNotifications();
  // Set the background messaging handler early on, as a named top-level function
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  runApp(
    ChangeNotifierProvider(
      create: (context) => ContactVisibilityProvider(),
      child: MyApp(),
    ),);
  // runApp(new MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (context, orientation, screenType) => MaterialApp(
        // initialRoute:'/' , 
        routes: {
          '/login': (context) => const LoginPage(),
        },
        title: 'SAFEWENT',
        theme: ThemeData(
          primarySwatch: Colors.green,
        ),
        debugShowCheckedModeBanner: false,
        home: const Splash(),
       
      ),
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
    SharedPreferences prefs = await SharedPreferences.getInstance();

    if (prefs.containsKey(Constants.token)) {
      Constants.tokenVal = prefs.getString(Constants.token)!;
    }
    if (prefs.containsKey(Constants.name)) {
      Constants.nameVal = prefs.getString(Constants.name)!;
    }
    if (prefs.containsKey(Constants.countryCode)) {
      Constants.countryCodeVal = prefs.getString(Constants.countryCode)!;
    }
    if (prefs.containsKey(Constants.email)) {
      Constants.emailVal = prefs.getString(Constants.email)!;
    }
    if (prefs.containsKey(Constants.bloodGroup)) {
      Constants.bloodGroupVal = prefs.getString(Constants.bloodGroup)!;
    }
    if (prefs.containsKey(Constants.profilePic)) {
      Constants.profilePicVal = prefs.getString(Constants.profilePic)!;
    }
    if (prefs.containsKey(Constants.phone)) {
      Constants.phoneVal = prefs.getString(Constants.phone)!;
    }
    if (prefs.containsKey(Constants.userID)) {
      Constants.userIDVal = prefs.getString(Constants.userID)!;
    }

    if (Constants.tokenVal.isEmpty) {
      // ignore: use_build_context_synchronously
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => const LoginPage()));
    } else {
      // ignore: use_build_context_synchronously
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => const Home()));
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

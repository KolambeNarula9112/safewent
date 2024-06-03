import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/auth/create_account.dart';

import '../home/home.dart';
import '../styles/styles.dart';

class AccountCreatedScreen extends StatelessWidget {
  const AccountCreatedScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: 100.h,
          width: 100.w,
          padding: EdgeInsets.all(10.w),
          decoration: const BoxDecoration(
            // color: success1,
            image: DecorationImage(
              image: AssetImage(
                'assets/images/bg.png',
              ),
              fit: BoxFit.fill,
            ),
          ),
          child: Column(
            children: [
              const Spacer(),
              Lottie.asset('assets/anims/ok_lottie.json',
                  height: 50.w, width: 50.w),
              SizedBox(
                height: 5.h,
              ),
              const Text(
                "Account Created",
                style: normalTextSemiBold,
              ),
              SizedBox(
                height: 2.h,
              ),
              Text(
                'Your account with Safewent is created successfully',
                style: smallTextMedium.copyWith(color: gray4),
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 5.h,
              ),
              const Spacer(),
              ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (context) => const Home()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary1,
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    textStyle: normalTextBold.copyWith(color: white),
                    minimumSize: const Size.fromHeight(60),
                  ),
                  child: const Text('Continue' ,style: TextStyle(color: white),)),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/home/home.dart';

import '../../../styles/styles.dart';

class OrderPlacedScreen extends StatelessWidget {
  const OrderPlacedScreen({Key? key}) : super(key: key);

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
                "Order Placed",
                style: normalTextSemiBold,
              ),
              Text('Your order was placed successfully.',
                  style: smallTextMedium.copyWith(color: gray4)),
              const Spacer(),
              ElevatedButton(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => const Home()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary1,
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    textStyle: normalTextBold.copyWith(color: white),
                    minimumSize: const Size.fromHeight(60),
                  ),
                  child: const Text(
                    'Back To Home',
                    style: TextStyle(color: white),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}

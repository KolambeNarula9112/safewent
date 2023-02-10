import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/styles/styles.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: 100.h,
        width: 100.w,
        padding: EdgeInsets.all(10.w),
        decoration: const BoxDecoration(
          // image: DecorationImage(
          //   image: AssetImage(
          //     'assets/images/bg.png',
          //   ),
          //   fit: BoxFit.fill,
          // ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 10.w,),
            Container(
              alignment: Alignment.centerLeft,
              child: Image.asset(
                'assets/images/logoLinear.png',
                height: 10.w,
                fit: BoxFit.fitHeight,
              ),
            ),
            SizedBox(
              height: 15.h,
            ),
            const Flexible(
              child: Text(
                'Create better together, Wherever',
                // style: heading3,
              ),
            ),
            SizedBox(height: 5.w,),
            const Flexible(
              child: Text(
                "Join the world's largest vehicle community...",
                style: smallTextSemiBold
              ),
            ),
            const Spacer(),

            ElevatedButton(
              onPressed: (){},
              style: ElevatedButton.styleFrom(
                backgroundColor: primary1,
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(vertical: 15),
                textStyle: normalTextBold.copyWith(color: white),
                maximumSize: const Size.fromHeight(60),
              ),
              child: const Text('Get Started')
            ),
          ],
        ),
      ),
    );
  }
}
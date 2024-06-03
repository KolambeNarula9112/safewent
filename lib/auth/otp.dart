import 'dart:async';
import 'dart:developer';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:softwent/api/api_urls.dart';
import 'package:softwent/auth/logged_in.dart';
import 'package:softwent/models/auth/otp_verify_model.dart';

import '../api/api_calls.dart';
import '../constants/constants.dart';
import '../main.dart';
import '../models/auth/generate_otp_model.dart';
import '../styles/styles.dart';
import 'login.dart';

class LoginOTP extends StatefulWidget {
  const LoginOTP({Key? key, required this.countryCode, required this.phone})
      : super(key: key);

  final String phone;
  final String countryCode;

  @override
  State<LoginOTP> createState() => _LoginOTPState();
}

class _LoginOTPState extends State<LoginOTP> {
  OtpFieldController otpController = OtpFieldController();

  String otp = '';

  bool isOTPincorrect = false;

  final ValueNotifier resendCodeRemainingTime =
      ValueNotifier<Duration>(const Duration(seconds: 60));

  late Timer resendCodeTimer;

  late OTPVerifyModel otpVerify;

  late GenerateOTPModel otpData;

  bool loading = false;

  runResendCodeTimer() {
    if (resendCodeRemainingTime.value < const Duration(seconds: 1)) {
      resendCodeRemainingTime.value = const Duration(seconds: 60);
    }
    resendCodeTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (resendCodeRemainingTime.value == Duration.zero) {
        resendCodeTimer.cancel();
      } else {
        resendCodeRemainingTime.value =
            resendCodeRemainingTime.value - const Duration(seconds: 1);
      }
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    if (resendCodeTimer.isActive) {
      resendCodeTimer.cancel();
    }
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    runResendCodeTimer();
    super.initState();
  }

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
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: 10.h,
                  ),
                  const Text(
                    'Enter code sent to your number',
                    style: heading3,
                  ),
                  SizedBox(
                    height: 5.w,
                  ),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                            "We sent it to the number +${widget.countryCode}${widget.phone}",
                            style: smallTextSemiBold),
                      ),
                      MaterialButton(
                        color: success1,
                        padding: EdgeInsets.zero,
                        minWidth: 30,
                        shape: const CircleBorder(),
                        onPressed: () {
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const LoginPage()));
                        },
                        child: const Icon(
                          Icons.edit,
                          color: white,
                          size: 15,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  OTPTextField(
                      controller: otpController,
                      length: 4,
                      width: MediaQuery.of(context).size.width,
                      textFieldAlignment: MainAxisAlignment.spaceAround,
                      fieldWidth: 12.w,
                      // fieldHeight: 22.w,
                      hasError: isOTPincorrect,
                      otpFieldStyle: OtpFieldStyle(
                        backgroundColor: isOTPincorrect ? cancel5 : transparent,
                      ),
                      // fieldStyle: FieldStyle.box,
                      outlineBorderRadius: 15,
                      style: heading4,
                      onChanged: (pin) {
                        otp = pin;
                        // print("Changed: " + pin);
                      },
                      onCompleted: (pin) {
                        otp = pin;
                        // print("Completed: " + pin);
                      }),
                  SizedBox(
                    height: 3.h,
                  ),
                  if (isOTPincorrect)
                    const Align(
                      alignment: Alignment.center,
                      child: Text(
                        'Incorrect OTP',
                        style: smallTextSemiBold,
                      ),
                    ),
                  const Spacer(),
                  ValueListenableBuilder(
                      valueListenable: resendCodeRemainingTime,
                      builder: (context, value, child) {
                        return Align(
                          alignment: Alignment.center,
                          child: resendCodeRemainingTime.value >
                                  const Duration(seconds: 0)
                              ? Text.rich(
                                  TextSpan(
                                      text: 'Resend code in ',
                                      style: smallTextSemiBold,
                                      children: [
                                        TextSpan(
                                          text:
                                              value.toString().substring(2, 7),
                                          style: smallTextBold.copyWith(
                                              color: primary1),
                                        ),
                                      ]),
                                )
                              : TextButton(
                                  onPressed: () async {
                                    runResendCodeTimer();
                                    await sendOTP();
                                  },
                                  child: Text(
                                    'Resend OTP',
                                    style: smallTextBold.copyWith(
                                        color: primary1,
                                        decoration: TextDecoration.underline),
                                  ),
                                ),
                        );
                      }),
                  SizedBox(
                    height: 2.h,
                  ),
                  ElevatedButton(
                      onPressed: () async {
                        if (otp.length == 4) {
                          await verifyOTP().then((verified) {
                            if (verified) {
                              Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => LoggedInScreen(
                                            isNewUser:
                                                Constants.nameVal == 'NULL' ||
                                                    Constants.nameVal == '',
                                          )));
                            } else {
                              setState(() {
                                isOTPincorrect = true;
                              });
                            }
                          });
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: loading ? primary9 : primary1,
                        shape: const StadiumBorder(),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        textStyle: normalTextBold.copyWith(color: white),
                        minimumSize: const Size.fromHeight(60),
                      ),
                      child: const Text(
                        'Verify',
                        style: TextStyle(color: white),
                      )),
                ],
              ),
              if (loading)
                const Center(
                  child: CircularProgressIndicator(),
                )
            ],
          ),
        ),
      ),
    );
  }

  Future<bool> verifyOTP() async {
    setState(() {
      loading = true;
    });
    APICalls apiCalls = APICalls(path: otpVerifyURL, body: {
      "countryCode": '${widget.countryCode}',
      "phone": widget.phone,
      "otp": otp
    });
    try {
      var response = await apiCalls.postData(withHeader: false);
      // print('123456');
      print(response);
      otpVerify = OTPVerifyModel.fromJSON(json: response!);

      SharedPreferences _prefs = await SharedPreferences.getInstance();
      log("+++++otp data+++++");
      log(response.toString());

      Constants.tokenVal = otpVerify.token;
      Constants.nameVal = otpVerify.data.name;
      Constants.countryCodeVal = otpVerify.data.countryCode;
      Constants.emailVal = otpVerify.data.email;
      Constants.profilePicVal = otpVerify.data.profilePic;
      Constants.phoneVal = otpVerify.data.phone;
      Constants.userIDVal = otpVerify.data.id;
      Constants.bloodGroupVal = otpVerify.data.bloodGroup;

      _prefs.setString(Constants.token, Constants.tokenVal);
      _prefs.setString(Constants.name, Constants.nameVal);
      _prefs.setString(Constants.countryCode, Constants.countryCodeVal);
      _prefs.setString(Constants.email, Constants.emailVal);
      _prefs.setString(Constants.profilePic, Constants.profilePicVal);
      _prefs.setString(Constants.phone, Constants.phoneVal);
      _prefs.setString(Constants.userID, Constants.userIDVal);
      _prefs.setString(Constants.bloodGroup, Constants.bloodGroupVal);

      setState(() {
        loading = false;
      });

      return otpVerify.status == 'Success';
    } catch (e) {
      print("Exception while calling VERIFY OTP API: $e");
      setState(() {
        loading = false;
      });
      return false;
    }
  }

  sendOTP() async {
    APICalls apiCalls = APICalls(path: otpGenerateURL, body: {
      "countryCode": widget.countryCode,
      "phone": widget.phone,
    });
    try {
      var response = await apiCalls.postData(withHeader: false);
      otpData = GenerateOTPModel.fromJSON(json: response!);
    } catch (e) {
      print("Exception while calling (re)SEND OTP API: $e");
    }
  }
}

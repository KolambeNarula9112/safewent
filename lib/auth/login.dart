import 'package:country_pickers/country.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/api/api_calls.dart';
import 'package:softwent/models/auth/generate_otp_model.dart';
import 'package:softwent/auth/otp.dart';
import 'package:softwent/styles/styles.dart';
import 'package:country_pickers/country_pickers.dart';
import 'package:softwent/api/api_urls.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _phoneController = TextEditingController();

  Country _selectedCountry = CountryPickerUtils.getCountryByPhoneCode('91');
  String errorText = '';
  late GenerateOTPModel otpData;

  @override
  void dispose() {
    // TODO: implement dispose
    _phoneController.dispose();
    super.dispose();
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 10.h,
              ),
              const Text(
                'Enter your Mobile Number',
                style: heading3,
              ),
              SizedBox(
                height: 5.w,
              ),
              const Text("We will send you a confirmation code",
                  style: smallTextSemiBold),
              SizedBox(
                height: 5.h,
              ),
              Container(
                  padding: const EdgeInsets.only(left:5),
                // padding: const EdgeInsets.all(5),
                height: 10.h,
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        showDialog(
                            context: context,
                            builder: (context) {
                              return CountryPickerDialog(
                                  isSearchable: true,
                                  onValuePicked: (Country country) => setState(
                                      () => _selectedCountry = country),
                                  title: const Text('Select your Country code'),
                                  itemBuilder: (country) {
                                    return Row(
                                      children: [
                                        CountryPickerUtils.getDefaultFlagImage(
                                            country),
                                        Flexible(
                                          child: Text(
                                            '  +${country.phoneCode} |  ${country.name} ',
                                            style: normalTextRegular,
                                          ),
                                        ),
                                      ],
                                    );
                                  });
                            });
                      },
                      child: CircleAvatar(
                          backgroundColor: Colors.transparent,
                          // radius: 10,
                          child: CountryPickerUtils.getDefaultFlagImage(
                              _selectedCountry)),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 2.w),
                      child: Text(
                        '|',
                        style: heading2.copyWith(fontWeight: FontWeight.w300),
                      ),
                    ),
                    SizedBox(
                      width: 60.w,
                      child: TextField(
                        controller: _phoneController,
                        style: largeTextMedium,
                        decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintStyle: normalTextRegular,
                            hintText: 'Phone No.',
                            counterText: ''),
                        maxLength: 10,
                        keyboardType: TextInputType.number,
                        onSubmitted: (s) {
                          _phoneController.text = s;
                          print(_selectedCountry.phoneCode +
                              _phoneController.text);
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                errorText,
                style: smallTextSemiBold.copyWith(color: cancel1),
              ),
              Container(
                height: 10,
              ),
              // const Spacer(),
              ElevatedButton(
                onPressed: () async {
                  if (_phoneController.text.length == 10) {
                    await sendOTP().then((otpsent) {
                      if (otpsent == null || !otpsent) {
                        setState(() {
                          errorText = 'Something went wrong';
                        });
                      }
                      if (otpsent) {
                        setState(() {
                          errorText = '';
                        });
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginOTP(
                              phone: _phoneController.text,
                              countryCode: _selectedCountry.phoneCode,
                            ),
                          ),
                        );
                      }
                    });
                  } else {
                    setState(() {
                      errorText = 'Invalid Phone Number!!!';
                    });
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary1,
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  textStyle: normalTextBold.copyWith(color: white),
                  maximumSize: const Size.fromHeight(60),
                ),
                child: const Text('Send OTP',style: TextStyle(color: white),),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  Future<bool> sendOTP() async {
    APICalls apiCalls = APICalls(path: otpGenerateURL, body: {
      "countryCode": _selectedCountry.phoneCode,
      "phone": _phoneController.text
    });
    try {
      var response = await apiCalls.postData(withHeader: false);
      print('login response');
      print(response);
      otpData = GenerateOTPModel.fromJSON(json: response!);
      return otpData.status == 'Success';
    } catch (e) {
      print('Exception while calling GENERATE OTP API: $e');
      return false;
    }
  }
}

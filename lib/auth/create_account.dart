import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/auth/logged_in.dart';
import 'package:softwent/models/profile/edit_profile_model.dart';

import '../api/api_calls.dart';
import '../api/api_urls.dart';
import '../constants/constants.dart';
import '../main.dart';
import '../styles/styles.dart';
import 'account_created.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({Key? key}) : super(key: key);

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController city = TextEditingController();
  final TextEditingController zip = TextEditingController();

  final ImagePicker _imagePicker = ImagePicker();

  XFile? img;

  String bloodGroup = 'Select Blood Group';
  late EditProfileModel editProfileModel;

  @override
  void dispose() {
    // TODO: implement dispose
    name.dispose();
    email.dispose();
    city.dispose();
    zip.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 10.h,
              ),
              const Text(
                'Create a New Account',
                style: heading3,
              ),
              SizedBox(
                height: 2.h,
              ),
              Text("Give information to create new account",
                  style: smallTextSemiBold.copyWith(color: grayt)),
              SizedBox(
                height: 2.h,
              ),
              GestureDetector(
                onTap: pickImage,
                child: Container(
                  height: 15.h,
                  width: 15.h,
                  margin: EdgeInsets.symmetric(vertical: 1.h),
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    border: Border.all(color: gray9, width: 1),
                    color: background,
                    shape: BoxShape.circle,
                  ),
                  child: img == null
                      ? Icon(
                          Icons.cloud_upload_outlined,
                          size: 5.h,
                        )
                      : CircleAvatar(
                          radius: 15.h,
                          child: Image.file(
                            File(img!.path),
                            fit: BoxFit.cover,
                          )),
                ),
              ),
              Text("Upload Profile Photo",
                  style: smallTextSemiBold.copyWith(color: grayt)),
              Container(
                width: 80.w,
                height: 7.h,
                margin: EdgeInsets.symmetric(vertical: 2.h),
                padding: EdgeInsets.all(1.h),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: name,
                  style: smallTextMedium,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintStyle: smallTextRegular.copyWith(color: gray3),
                    hintText: 'Enter full name',
                  ),
                  keyboardType: TextInputType.text,
                  onSubmitted: (s) {
                    name.text = s;
                  },
                ),
              ),
              Container(
                width: 80.w,
                height: 7.h,
                padding: EdgeInsets.all(1.h),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: email,
                  style: smallTextMedium,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintStyle: smallTextRegular.copyWith(color: gray3),
                    hintText: 'Enter email address',
                  ),
                  keyboardType: TextInputType.emailAddress,
                  onSubmitted: (s) {
                    email.text = s;
                  },
                ),
              ),
              Container(
                width: 80.w,
                height: 7.h,
                margin: EdgeInsets.symmetric(vertical: 2.h),
                padding: EdgeInsets.all(1.h),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton(
                    value: bloodGroup,
                    style: smallTextRegular.copyWith(color: gray3),
                    items: [
                      'Select Blood Group',
                      'A+',
                      'A-',
                      'B+',
                      'B-',
                      'O+',
                      'O-',
                      'AB+',
                      'AB-'
                    ].map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          bloodGroup = value;
                        });
                      }
                    },
                  ),
                ),
              ),
              Row(
                children: [
                  Container(
                    width: 38.w,
                    height: 7.h,
                    margin: EdgeInsets.symmetric(vertical: 0.h),
                    padding: EdgeInsets.all(1.h),
                    decoration: BoxDecoration(
                      color: background,
                      border: Border.all(color: gray9, width: 1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextField(
                      controller: city,
                      style: smallTextMedium,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintStyle: smallTextRegular.copyWith(color: gray3),
                        hintText: 'Enter City name',
                      ),
                      keyboardType: TextInputType.text,
                      onSubmitted: (s) {
                        city.text = s;
                      },
                    ),
                  ),
                  SizedBox(
                    width: 4.w,
                  ),
                  Column(
                    children: [
                      Container(
                        width: 38.w,
                        height: 7.h,
                        margin: EdgeInsets.symmetric(vertical: 0.h),
                        padding: EdgeInsets.all(1.h),
                        decoration: BoxDecoration(
                          color: background,
                          border: Border.all(color: gray9, width: 1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextField(
                          controller: zip,
                          style: smallTextMedium,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintStyle: smallTextRegular.copyWith(color: gray3),
                            hintText: 'Enter Zip code',
                          ),
                          keyboardType: TextInputType.number,
                          onSubmitted: (s) {
                            zip.text = s;
                          },
                        ),
                      ),
                    ],
                  )
                ],
              ),
              SizedBox(
                height: 8.h,
              ),
              ElevatedButton(
                onPressed: () async {
                  await checkCreateProfile().then((profileUpdated) {
                    if (profileUpdated) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const AccountCreatedScreen()),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text(
                                'Something Went Wrong, Profile was not updated!')),
                      );
                    }
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary1,
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  textStyle: normalTextBold.copyWith(color: white),
                  minimumSize: const Size.fromHeight(60),
                ),
                child: const Text('Create Account',style: TextStyle(color: white),),
              ),
            ],
          ),
        ),
      ),
    );
  }

  pickImage() async {
    showModalBottomSheet<void>(
        context: context,
        builder: (context) {
          return Container(
            height: 20.h,
            color: gray2,
            padding: EdgeInsets.all(2.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () async {
                        Navigator.pop(context);
                        try {
                          XFile? i = await _imagePicker.pickImage(
                              source: ImageSource.gallery);
                          if (i != null) {
                            setState(() {
                              img = i;
                            });
                          }
                        } on PlatformException catch (e) {
                          print(
                              'Image could not be picked. Platform Exception : $e');
                        }
                      },
                      icon: const Icon(
                        Icons.image,
                        color: white,
                        size: 40,
                      ),
                    ),
                    SizedBox(
                      height: 1.h,
                    ),
                    Text(
                      'From Gallery',
                      style: smallTextSemiBold.copyWith(color: white),
                    ),
                  ],
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () async {
                        Navigator.pop(context);
                        try {
                          XFile? i = await _imagePicker.pickImage(
                              source: ImageSource.camera);
                          if (i != null) {
                            setState(() {
                              img = i;
                            });
                          }
                        } on PlatformException catch (e) {
                          print(
                              'Image could not be picked. Platform Exception : $e');
                        }
                      },
                      icon: const Icon(
                        Icons.camera,
                        color: white,
                        size: 40,
                      ),
                    ),
                    SizedBox(
                      height: 1.h,
                    ),
                    Text(
                      'From Camera',
                      style: smallTextSemiBold.copyWith(color: white),
                    ),
                  ],
                ),
              ],
            ),
          );
        });

    // await _displayPickImageDialog(context!,
    //         (double? maxWidth, double? maxHeight, int? quality) async {
    //       try {
    //         final XFile? pickedFile = await _picker.pickImage(
    //           source: source,
    //           maxWidth: maxWidth,
    //           maxHeight: maxHeight,
    //           imageQuality: quality,
    //         );
    //         setState(() {
    //           _setImageFileListFromFile(pickedFile);
    //         });
    //       } catch (e) {
    //         setState(() {
    //           _pickImageError = e;
    //         });
    //       }
    //     });
  }

  Future<bool> checkCreateProfile() async {
    if (name.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Name not added!')),
      );
      return false;
    } else if (email.text.isEmpty ||
        !RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
            .hasMatch(email.text)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid Email!')),
      );
      return false;
    } else if (bloodGroup == 'Select Blood Group') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Blood Group not selected!')),
      );
      return false;
    } else if (city.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('City not added!')),
      );
      return false;
    } else if (zip.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ZipCode not added!')),
      );return false;
    }
    // else if(img == null){
    //   ScaffoldMessenger.of(context).
    //   showSnackBar(
    //     const SnackBar(
    //         content: Text('Image not Selected!')
    //     ),
    //   );
    //   return false;
    // }
    return await createProfile();
  }

  Future<bool> createProfile() async {
    print(Constants.tokenVal);
    APICalls apiCalls = APICalls(path: updateProfileURL, body: {
      'name': name.text,
      'email': email.text,
      'bloodGroup': bloodGroup,
      'city': city.text,
      'zipcode': zip.text,
    });
    Map<String, dynamic>? response;
    try {
      if (img != null) {
        response = await apiCalls.postReqFormData(
            withFiles: true, files: {'profilePhoto': img!.path});
      } else {
        response = await apiCalls.postData();
      }
      editProfileModel = EditProfileModel.fromJSON(json: response!);
      print(response);
      if (editProfileModel.status) {
        Constants.nameVal = editProfileModel.name;
        Constants.emailVal = editProfileModel.email;
        Constants.bloodGroupVal = editProfileModel.bloodGroup;
        Constants.profilePicVal = editProfileModel.profilePicture;
        Constants.cityVal = editProfileModel.city;
        Constants.zipyVal = editProfileModel.zipcode;
      }

      return editProfileModel.status;
    } catch (e) {
      print('Exception while calling GENERATE OTP API: $e');
      return false;
    }
  }
}

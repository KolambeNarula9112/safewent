import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import '../../api/api_calls.dart';
import '../../api/api_urls.dart';
import '../../constants/constants.dart';
import '../../main.dart';
import '../../models/profile/edit_profile_model.dart';
import '../../styles/styles.dart';
import 'changenotifier.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({Key? key, required this.updated}) : super(key: key);

  final VoidCallback updated;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final ImagePicker _imagePicker = ImagePicker();
  bool isSwitched = false;

  XFile? img;

  String bloodGroup = Constants.bloodGroupVal != 'NULL'
      ? Constants.bloodGroupVal
      : 'Select Blood Group'; // Constants.bloodGroupVal;
  final TextEditingController name =
      TextEditingController(text: Constants.nameVal);
  final TextEditingController email =
      TextEditingController(text: Constants.emailVal);
  final TextEditingController phone =
      TextEditingController(text: Constants.phoneVal);

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        leadingWidth: 8.w,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Edit Profile',
          style: heading5,
        ),
      ),
      backgroundColor: white,
      body: SingleChildScrollView(
        child: Padding(
          padding:
              EdgeInsets.only(left: 5.w, right: 5.w, bottom: 8.h, top: 2.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                        ? Image.network(
                            Constants.baseMediaURL + Constants.profilePicVal,
                            errorBuilder: (context, object, stacktrace) {
                              return Icon(
                                Icons.cloud_upload_outlined,
                                size: 5.h,
                              );
                            },
                          )
                        : Image.file(
                            File(img!.path),
                            fit: BoxFit.cover,
                          )),
              ),
              Text("Upload Profile Photo",
                  style: smallTextSemiBold.copyWith(color: grayt)),
              Container(
                width: 90.w,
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
                    hintText: 'Enter your name here',
                  ),
                  keyboardType: TextInputType.text,
                  onSubmitted: (s) {
                    name.text = s;
                  },
                ),
              ),
              Container(
                width: 90.w,
                height: 7.h,
                padding: EdgeInsets.all(1.h),
                margin: EdgeInsets.only(bottom: 2.h),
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
                    hintText: 'Email',
                  ),
                  keyboardType: TextInputType.emailAddress,
                  onSubmitted: (s) {
                    email.text = s;
                  },
                ),
              ),
              Container(
                width: 90.w,
                height: 7.h,
                padding: EdgeInsets.all(1.h),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  enabled: false,
                  controller: phone,
                  style: smallTextMedium,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                  ),
                  keyboardType: TextInputType.number,
                  onSubmitted: (s) {
                    phone.text = s;
                  },
                ),
              ),
              Container(
                width: 90.w,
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
              Container(
                width: 90.w,
                height: 7.h,
                padding: EdgeInsets.all(1.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Show Contacts', // Add a label if needed
                      style: normalTextMedium.copyWith(
                          color: gray3,
                          fontWeight: FontWeight
                              .w500), // Adjust the font size as needed
                    ),
                    Switch(
                      value: Provider.of<ContactVisibilityProvider>(context)
                          .showContacts,
                      onChanged: (valuee) {
                        print("value123456:$valuee");
                        Provider.of<ContactVisibilityProvider>(context,
                                listen: false)
                            .toggleShowContacts(valuee);
                      },
                      activeColor: Colors.white,
                      activeTrackColor: Colors.green,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primary1,
        elevation: 0,
        onPressed: () async {
          bool showDetails =
              Provider.of<ContactVisibilityProvider>(context, listen: false)
                  .showContacts; 
          await checkUpdateProfile(showDetails).then((profileUpdated) {
            if (profileUpdated) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Profile Updated Successfully.'),
                  backgroundColor: success1,
                ),
              );
              Navigator.pop(context);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content:
                      Text('Something Went Wrong, Profile was not updated!'),
                  backgroundColor: cancel1,
                ),
              );
            }
          });
        },
        label: Text(
          'Save Profile',
          style: normalTextBold.copyWith(color: white),
        ),
        extendedPadding: EdgeInsets.symmetric(horizontal: 30.w),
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
  }

  Future<bool> checkUpdateProfile(showDetails) async {
    if (name.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Name not added!')),
      );
      return false;
    } else if (email.text.isEmpty ||
        !email.text.contains('@') ||
        !email.text.contains('.') ||
        email.text.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid Email!')),
      );
      return false;
    } else if (bloodGroup == 'Select Blood Group') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Blood Group not selected!')),
      );
      return false;
    }

    return await updateProfile();
  }

  Future<bool> updateProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Get the existing profile picture URL if no new image is selected
    String existingProfilePic = prefs.getString(Constants.profilePic) ?? '';


    bool showDetailsValue =
        Provider.of<ContactVisibilityProvider>(context, listen: false)
            .showContacts;

    Map<String, String> body = {
      'name': name.text,
      'email': email.text,
      'bloodGroup': bloodGroup,
      'showDetails': showDetailsValue.toString(),
      'profilePicture': img != null ? '' : existingProfilePic,
    };       

    APICalls apiCalls = APICalls(path: updateProfileURL, body: body);

    try {
      Map<String, dynamic>? response;
      if (img != null) {
        response = await apiCalls.postReqFormData(
          withFiles: true,
          files: {'profilePhoto': img!.path},
        );
        debugPrint('!@#!@# -1');
      } else {
        response = await apiCalls.postReqFormData(withFiles: false);
      }

      var editProfileModel = EditProfileModel.fromJSON(json: response!);
      if (editProfileModel.status) {
        debugPrint('!@#!@#');

        Constants.nameVal = editProfileModel.name;
        Constants.profilePicVal =
            img != null ? editProfileModel.profilePicture : existingProfilePic;
        Constants.bloodGroupVal = editProfileModel.bloodGroup;
        Constants.emailVal = editProfileModel.email;
        Constants.showDetails = editProfileModel.showDetails;

        prefs.setString(Constants.name, Constants.nameVal);
        prefs.setString(Constants.email, Constants.emailVal);
        prefs.setString(Constants.bloodGroup, Constants.bloodGroupVal);
        prefs.setString(Constants.profilePic, Constants.profilePicVal);
      prefs.setString('ShowContacts', showDetailsValue.toString());
      }

      print("123456:$response");
      widget.updated();

      return editProfileModel.status;
    } catch (e) {
      debugPrint('Exception while updating profile: $e');
      return false;
    }
  }
}

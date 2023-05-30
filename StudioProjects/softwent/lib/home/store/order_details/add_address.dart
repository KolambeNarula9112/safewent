import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/api/api_urls.dart';

import '../../../api/api_calls.dart';
import '../../../constants/constants.dart';
import '../../../styles/styles.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({Key? key}) : super(key: key);

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {

  TextEditingController name = TextEditingController();
  TextEditingController street = TextEditingController();
  TextEditingController pin = TextEditingController();
  TextEditingController city = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController state = TextEditingController();

  String errorText = '';
  String addressType = 'Home';

  @override
  void dispose() {
    // TODO: implement dispose
    street.dispose();
    name.dispose();
    pin.dispose();
    city.dispose();
    state.dispose();
    phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Address', style: heading5,),
        backgroundColor: gray10,
        elevation: 0,
        leadingWidth: 30,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: gray3,),
          onPressed: (){
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(top: 5.w, left: 5.w, right: 5.w, bottom: 10.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.center,
                child: Text(errorText, style: normalTextSemiBold.copyWith(color: cancel1),
                ),
              ),
              const Text(
                  "Name",
                  style: smallTextSemiBold,
              ),
              Container(
                width: 90.w,
                height: 7.h,
                margin: EdgeInsets.only(top: 1.h, bottom: 2.h),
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
                    hintText: 'Enter Name',
                  ),
                  keyboardType: TextInputType.text,
                  onSubmitted: (s) {
                    name.text = s;
                  },
                ),
              ),

              const Text(
                  "Street Address",
                  style: smallTextSemiBold,
              ),
              Container(
                width: 90.w,
                height: 7.h,
                margin: EdgeInsets.only(top: 1.h, bottom: 2.h),
                padding: EdgeInsets.all(1.h),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: street,
                  style: smallTextMedium,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintStyle: smallTextRegular.copyWith(color: gray3),
                    hintText: 'Enter Street Address',
                  ),
                  keyboardType: TextInputType.text,
                  onSubmitted: (s) {
                    street.text = s;
                  },
                ),
              ),



              const Text(
                  "City",
                  style: smallTextSemiBold,
              ),
              Container(
                width: 90.w,
                height: 7.h,
                margin: EdgeInsets.only(top: 1.h, bottom: 2.h),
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
                    hintText: 'Enter City',
                  ),
                  keyboardType: TextInputType.text,
                  onSubmitted: (s) {
                    city.text = s;
                  },
                ),
              ),
              const Text(
                "PIN",
                style: smallTextSemiBold,
              ),
              Container(
                width: 90.w,
                height: 7.h,
                margin: EdgeInsets.only(top: 1.h, bottom: 2.h),
                padding: EdgeInsets.all(1.h),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: pin,
                  style: smallTextMedium,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintStyle: smallTextRegular.copyWith(color: gray3),
                    hintText: 'Enter PINCODE',
                  ),
                  keyboardType: TextInputType.number,
                  onSubmitted: (s) {
                    pin.text = s;
                  },
                ),
              ),
              const Text(
                "State",
                style: smallTextSemiBold,
              ),
              Container(
                width: 90.w,
                height: 7.h,
                margin: EdgeInsets.only(top: 1.h, bottom: 2.h),
                padding: EdgeInsets.all(1.h),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: state,
                  style: smallTextMedium,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintStyle: smallTextRegular.copyWith(color: gray3),
                    hintText: 'Enter State',
                  ),
                  keyboardType: TextInputType.text,
                  onSubmitted: (s) {
                    state.text = s;
                  },
                ),
              ),

              const Text(
                "Phone Number",
                style: smallTextSemiBold,
              ),
              Container(
                width: 90.w,
                height: 7.h,
                margin: EdgeInsets.only(top: 1.h, bottom: 2.h),
                padding: EdgeInsets.all(1.h),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: phone,
                  style: smallTextMedium,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintStyle: smallTextRegular.copyWith(color: gray3),
                    hintText: 'Enter Phone Number',
                  ),
                  keyboardType: TextInputType.number,
                  onSubmitted: (s) {
                    phone.text = s;
                  },
                ),
              ),
              const Text(
                "Address Type",
                style: smallTextSemiBold,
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
                  value: addressType,
                  style: smallTextRegular.copyWith(color: gray3),
                  items: [
                    'Home', 'Office', 'Other'
                  ].map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        addressType = value;
                      });
                    }
                  },
                ),
              ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primary1,
        onPressed: () async {
          if (checkSaveAddress()){
            await saveAddress().then((added) {
              if (added){
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Address Added Successfully'), backgroundColor: primary1,));
              } else{
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Something went Wrong.Address could not be Added.'), backgroundColor: cancel1,));
              }
              Navigator.of(context).pop(added);
            });
          }
        },
        label : Text('Save Address', style: normalTextBold.copyWith(color: white),),
        extendedPadding: EdgeInsets.symmetric(horizontal: 30.w),
      ),
    );
  }

  bool checkSaveAddress() {
    if (name.text.isEmpty){
      setState(() {
        errorText = 'Name cannot be Empty';
      });
      return false;
    }else if (street.text.isEmpty){
      setState(() {
        errorText = 'Street Address cannot be Empty';
      });
      return false;
    } else if(city.text.isEmpty){
      setState(() {
        errorText = 'City cannot be Empty';
      });
      return false;
    } else if (pin.text.isEmpty){
      setState(() {
        errorText = 'PIN cannot be Empty';
      });
      return false;
    } else if (pin.text.length != 6){
      setState(() {
        errorText = 'Invalid PIN';
      });
      return false;
    } else if( state.text.isEmpty){
      setState(() {
        errorText = 'State cannot be Empty';
      });
      return false;
    } else if (phone.text.isEmpty){
      setState(() {
        errorText = 'Phone cannot be Empty';
      });
      return false;
    }else if (phone.text.length != 10){
      setState(() {
        errorText = 'Invalid Phone Number';
      });
      return false;
    }
    return true;
  }

  Future<bool> saveAddress() async {
    APICalls apiCalls = APICalls(path: addressesURL, body: {
      "userid" : Constants.userIDVal,
      "addressType" : addressType,
      "addressName" : name.text,
      "streetAdd" : street.text,
      "city" : city.text,
      "state" : state.text,
      "pincode" : pin.text,
      "mobilenumber": phone.text,
      "createdBy": Constants.userIDVal,
    });
    try{
      var response = await apiCalls.postData();
      if (response?.isNotEmpty??false){
        return response!['status'] == 'Success';
      }
    }
    catch(e){
      print('Exception while calling ADD ADDRESS API : $e');
    }
    return false;
  }
}
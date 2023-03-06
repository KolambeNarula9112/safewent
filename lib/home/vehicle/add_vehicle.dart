import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../styles/styles.dart';

class AddVehicleScreen extends StatefulWidget {
  const AddVehicleScreen({Key? key}) : super(key: key);

  @override
  State<AddVehicleScreen> createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen> {


  String vehicleType = 'Select';
  String carBrand = 'Select';
  String carModel = 'Select';
  String registrationNumber = '';



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: black),
          onPressed: (){
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(5.w),
        child: SingleChildScrollView(
          child:Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.center,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    CircleAvatar(backgroundColor : cancel1, radius: 20.w,),
                    Positioned(
                      right: -10,
                      bottom: 0,
                      child: ElevatedButton(
                        onPressed: (){},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: black,
                          shape: const CircleBorder(),
                        ),
                        child: const Icon(Icons.edit, color: white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Text('Vehicle Type', style: smallTextMedium.copyWith(color: gray3),),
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
                child: DropdownButtonHideUnderline(
                  child: DropdownButton(
                    value: vehicleType,
                    style: smallTextRegular.copyWith(color: gray3),
                    items: [
                      'Select', 'A', 'B', 'C'
                    ].map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null){
                        setState(() {
                          vehicleType = value;
                        });
                      }
                    },
                  ),
                ),
              ),
              Text('Car Brand', style: smallTextMedium.copyWith(color: gray3),),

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
                child: DropdownButtonHideUnderline(
                  child: DropdownButton(
                    value: carBrand,
                    style: smallTextRegular.copyWith(color: gray3),
                    items: [
                      'Select', 'A', 'B', 'C'
                    ].map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null){
                        setState(() {
                          carBrand = value;
                        });
                      }
                    },
                  ),
                ),
              ),
              Text('Select Car Model', style: smallTextMedium.copyWith(color: gray3),),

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
                child: DropdownButtonHideUnderline(
                  child: DropdownButton(
                    value: carModel,
                    style: smallTextRegular.copyWith(color: gray3),
                    items: [
                      'Select', 'A', 'B', 'C'
                    ].map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null){
                        setState(() {
                          carModel = value;
                        });
                      }
                    },
                  ),
                ),
              ),
              Text('Reg. Number', style: smallTextMedium.copyWith(color: gray3),),
              Container(
                width: 90.w,
                height: 7.h,
                margin: EdgeInsets.only(top: 1.h, bottom: 6.h),
                padding: EdgeInsets.all(1.h),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Enter registration number',
                    hintStyle: smallTextMedium.copyWith(color: gray3),
                    border: InputBorder.none
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: (){},
        label: Text('Save', style: normalTextBold.copyWith(color: white),),
        elevation: 0,
        backgroundColor: primary1,
        extendedPadding: EdgeInsets.symmetric(horizontal: 35.w),
      ),
    );
  }

}

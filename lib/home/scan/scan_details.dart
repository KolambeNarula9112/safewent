import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../styles/styles.dart';

class ScanDetailsScreen extends StatefulWidget {
  const ScanDetailsScreen({Key? key}) : super(key: key);

  @override
  State<ScanDetailsScreen> createState() => _ScanDetailsScreenState();
}

class _ScanDetailsScreenState extends State<ScanDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_left, color: black,),
          onPressed: (){
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.h),
              decoration: BoxDecoration(
                color: gray10,
                border: Border.all(color: gray3, width: 1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text('DL 1PS 6789', style: heading4,),
            ),
            SizedBox(height: 2.h,),
            const Text('This Vehicle belongs to', style: heading3,),
            SizedBox(height: 2.h,),
            ListTile(
              tileColor: white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              leading: CircleAvatar(radius: 8.w, backgroundColor: cancel3,),
              title: const Text('Shivank Thakur', style: smallTextSemiBold,),
              subtitle: Text('+911234567890',style: extraSmallTextSemiBold.copyWith(color: gray3),),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 15,
                    backgroundColor: primary1,
                    child: IconButton(
                      onPressed: (){},
                      icon: const Icon(Icons.phone, color: white, size: 15,),
                    ),
                  ),
                  SizedBox(width: 2.w,),
                  CircleAvatar(
                    radius: 15,
                    backgroundColor: primary1,
                    child: IconButton(
                      onPressed: (){},
                      icon: const Icon(Icons.alarm_rounded, color: white, size: 15, ),
                    ),
                  ),
                  /*ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary1,
                      shape: const CircleBorder(),
                    ),
                    onPressed: (){},
                    child: const Icon(Icons.phone, color: white,),
                  ),
                  MaterialButton(
                    shape: const CircleBorder(),
                    color: primary1,
                    onPressed: (){},
                    child: const Icon(Icons.telegram, color: white,),
                  ),*/
                ],
              ),
            ),
            SizedBox(height: 3.h,),
            Text('Mark Vehicle',style: smallTextMedium.copyWith(color: gray3),),
            Container(
              width: 90.w,
              height: 7.h,
              margin: EdgeInsets.symmetric(vertical: 1.h),
              padding: EdgeInsets.all(1.h),
              decoration: BoxDecoration(
                color: background,
                border: Border.all(color: gray9, width: 1),
                borderRadius: BorderRadius.circular(10),
              ),
              /*child: DropdownButtonHideUnderline(
                child: DropdownButton(
                  value: bloodGroup,
                  style: smallTextRegular.copyWith(color: gray3),
                  items: [
                    'Select Blood Group' , 'A+', 'A-', 'B+','B-','O+','O-','AB+','AB-'
                  ].map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null){
                      setState(() {
                      });
                    }
                  },
                ),
              ),*/
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: cancel1,
        elevation: 0,
        onPressed: () {},
        label : Text('SOS Call', style: normalTextBold.copyWith(color: white),),
        extendedPadding: EdgeInsets.symmetric(horizontal: 30.w),
      ),
    );
  }
}
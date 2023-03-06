import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../styles/styles.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({Key? key}) : super(key: key);

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {

  TextEditingController houseNum = TextEditingController();
  TextEditingController street = TextEditingController();
  TextEditingController locality = TextEditingController();
  TextEditingController city = TextEditingController();
  TextEditingController state = TextEditingController();
  TextEditingController phone = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    street.dispose();
    houseNum.dispose();
    locality.dispose();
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
              const Text(
                  "House Number",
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
                  controller: houseNum,
                  style: smallTextMedium,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintStyle: smallTextRegular.copyWith(color: gray3),
                    hintText: 'Enter House Number',
                  ),
                  keyboardType: TextInputType.text,
                  onSubmitted: (s) {
                    houseNum.text = s;
                  },
                ),
              ),

              const Text(
                  "Street",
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
                    hintText: 'Enter Street',
                  ),
                  keyboardType: TextInputType.text,
                  onSubmitted: (s) {
                    street.text = s;
                  },
                ),
              ),

              const Text(
                  "Locality",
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
                  controller: locality,
                  style: smallTextMedium,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintStyle: smallTextRegular.copyWith(color: gray3),
                    hintText: 'Locality',
                  ),
                  keyboardType: TextInputType.text,
                  onSubmitted: (s) {
                    locality.text = s;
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
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primary1,
        onPressed: () {},
        label : Text('Save Address', style: normalTextBold.copyWith(color: white),),
        extendedPadding: EdgeInsets.symmetric(horizontal: 30.w),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/styles/styles.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        leadingWidth: 8.w,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: black,),
          onPressed: (){
            Navigator.pop(context);
          },
        ),
        title: const Text('Notification', style: heading5,),
      ),
      backgroundColor: white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(5.w),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Today', style: smallTextSemiBold,),
                  ElevatedButton(
                    onPressed: (){},
                    style: ElevatedButton.styleFrom(
                      shape: const StadiumBorder(),
                      backgroundColor: primary9,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    ),
                    child: Text('Clear', style: smallTextMedium.copyWith(color: primary2),),
                  ),
                ],
              ),
              Container(
                width: 90.w,
                height: 10.h,
                padding: EdgeInsets.symmetric(vertical: 1.h),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: gray9, width: 1),),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 10.w,
                      width: 10.w,
                      margin: EdgeInsets.only(right: 2.w),
                      decoration: BoxDecoration(
                        color: gray9,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.notifications_none, color: gray4,),
                    ),
                    SizedBox(
                      width: 75.w,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Order Placed', style: normalTextSemiBold,),
                              Text('10 Min Ago', style: extraSmallTextMedium.copyWith(color: gray3)),
                            ],
                          ),
                          Text(
                            'Your order for some product is successfully placed',
                            style: smallTextMedium.copyWith(color: gray3),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 90.w,
                height: 10.h,
                padding: EdgeInsets.symmetric(vertical: 1.h),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: gray9, width: 1),),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 10.w,
                      width: 10.w,
                      margin: EdgeInsets.only(right: 2.w),
                      decoration: BoxDecoration(
                        color: gray9,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.notifications_none, color: gray4,),
                    ),
                    SizedBox(
                      width: 75.w,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Order Placed', style: normalTextSemiBold.copyWith(color: primary1),),
                              Text('10 Min Ago', style: extraSmallTextMedium.copyWith(color: gray3)),
                            ],
                          ),
                          Text(
                            'Your order for some product is successfully placed',
                            style: smallTextMedium.copyWith(color: gray3),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Yesterday', style: smallTextSemiBold,),
                  ElevatedButton(
                    onPressed: (){},
                    style: ElevatedButton.styleFrom(
                      shape: const StadiumBorder(),
                      backgroundColor: primary9,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    ),
                    child: Text('Clear', style: smallTextMedium.copyWith(color: primary2),),
                  ),
                ],
              ),
              Container(
                width: 90.w,
                height: 10.h,
                padding: EdgeInsets.symmetric(vertical: 1.h),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: gray9, width: 1),),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 10.w,
                      width: 10.w,
                      margin: EdgeInsets.only(right: 2.w),
                      decoration: BoxDecoration(
                        color: gray9,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.notifications_none, color: gray4,),
                    ),
                    SizedBox(
                      width: 75.w,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Order Placed', style: normalTextSemiBold,),
                              Text('10 Min Ago', style: extraSmallTextMedium.copyWith(color: gray3)),
                            ],
                          ),
                          Text(
                            'Your order for some product is successfully placed',
                            style: smallTextMedium.copyWith(color: gray3),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 90.w,
                height: 10.h,
                padding: EdgeInsets.symmetric(vertical: 1.h),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: gray9, width: 1),),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 10.w,
                      width: 10.w,
                      margin: EdgeInsets.only(right: 2.w),
                      decoration: BoxDecoration(
                        color: gray9,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.notifications_none, color: gray4,),
                    ),
                    SizedBox(
                      width: 75.w,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Order Placed', style: normalTextSemiBold.copyWith(color: primary1),),
                              Text('10 Min Ago', style: extraSmallTextMedium.copyWith(color: gray3)),
                            ],
                          ),
                          Text(
                            'Your order for some product is successfully placed',
                            style: smallTextMedium.copyWith(color: gray3),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

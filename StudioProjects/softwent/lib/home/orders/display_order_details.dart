import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/home/orders/cancel_order.dart';

import '../../styles/styles.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({Key? key}) : super(key: key);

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
        title: const Text('Order Detail', style: heading5,),
      ),
      backgroundColor: white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 5.w, right: 5.w, top: 5.w, bottom: 4.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text.rich(
                TextSpan(
                  text: 'Order ID : ',
                  style: smallTextMedium,
                  children: [
                    TextSpan(
                      text: 'IHCB5645J',
                      style: smallTextSemiBold
                    ),
                  ]
                ),
              ),

              Container(
                height: 35.w,
                width: 94.w,
                padding: EdgeInsets.symmetric(vertical: 5.w),
                decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: gray8, width: 1))
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 25.w,
                      height: 25.w,
                      decoration: BoxDecoration(
                          color: gray10,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: gray9)
                      ),
                    ),
                    SizedBox(width: 3.w),
                    SizedBox(
                      width: 50.w,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Gray Motorcycle Helmet', style: normalTextMedium, maxLines: 1, overflow: TextOverflow.clip,),
                          const Text('\$100.00', style: smallTextBold),
                          const Text('Qty : 1', style: smallTextSemiBold),
                          const Spacer(),
                          Text.rich(
                            TextSpan(
                                text: 'Estimated Delivery on ',
                                style: extraSmallTextMedium,
                                children: [
                                  TextSpan(
                                    text: '12 Feb',
                                    style: extraSmallTextMedium.copyWith(color: primary1),
                                  ),
                                ]
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    SizedBox(
                      width: 10.w,
                      child: IconButton(
                          onPressed: (){},
                          icon: const Icon(Icons.chevron_right)
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(vertical: 1.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Order Confirmed', style: smallTextMedium,),
                    Text('8 Feb 2022, Wednesday', style: extraSmallTextMedium.copyWith(color: gray3),),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 1.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Order Confirmed', style: smallTextMedium,),
                    Text('8 Feb 2022, Wednesday', style: extraSmallTextMedium.copyWith(color: gray3),),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 1.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Order Confirmed', style: smallTextMedium,),
                    Text('8 Feb 2022, Wednesday', style: extraSmallTextMedium.copyWith(color: gray3),),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 1.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Order Confirmed', style: smallTextMedium,),
                    Text('8 Feb 2022, Wednesday', style: extraSmallTextMedium.copyWith(color: gray3),),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 1.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Order Confirmed', style: smallTextMedium,),
                    Text('8 Feb 2022, Wednesday', style: extraSmallTextMedium.copyWith(color: gray3),),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          //if delivered
          FloatingActionButton.extended(
            backgroundColor: success5,
            elevation: 0,
            onPressed: () {
              // Navigator.push(context, MaterialPageRoute(builder: (context) => CancelOrderScreen()));
            },
            label : Text('Download Invoice', style: normalTextBold.copyWith(color: success1),),
            extendedPadding: EdgeInsets.symmetric(horizontal: 27.w),
          ),
          //if delivered
          SizedBox(height: 1.h,),
          //if delivered
          FloatingActionButton.extended(
            backgroundColor: primary1,
            elevation: 0,
            onPressed: () {
              // Navigator.push(context, MaterialPageRoute(builder: (context) => CancelOrderScreen()));
            },
            label : Text('Write a Review', style: normalTextBold.copyWith(color: white),),
            extendedPadding: EdgeInsets.symmetric(horizontal: 30.w),
          ),
          //if delivered
          SizedBox(height: 1.h,),
          //if not delivered
          FloatingActionButton.extended(
            backgroundColor: cancel5,
            elevation: 0,
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => CancelOrderScreen()));
            },
            label : Text('Cancel Order', style: normalTextBold.copyWith(color: cancel1),),
            extendedPadding: EdgeInsets.symmetric(horizontal: 30.w),
          ),
        ],
      )
    );
  }
}

import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../styles/styles.dart';

class CancelOrderScreen extends StatefulWidget {
  const CancelOrderScreen({Key? key}) : super(key: key);

  @override
  State<CancelOrderScreen> createState() => _CancelOrderScreenState();
}

class _CancelOrderScreenState extends State<CancelOrderScreen> {

  String orderCancelReason = 'Reason for Cancellation';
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
        title: const Text('Order Cancellation', style: heading5,),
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
              SizedBox(height: 2.h,),
              Text(
                'Reason',
                style: smallTextMedium.copyWith(color: gray3),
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
                    value: orderCancelReason,
                    style: smallTextRegular.copyWith(color: gray3),
                    items: [
                      'Reason for Cancellation' , 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h'
                    ].map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null){
                        setState(() {
                          orderCancelReason = value;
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
        backgroundColor: cancel1,
        elevation: 0,
        onPressed: () {
          // Navigator.push(context, MaterialPageRoute(builder: (context) => CancelOrderScreen()));
        },
        label : Text('Cancel Order', style: normalTextBold.copyWith(color: white),),
        extendedPadding: EdgeInsets.symmetric(horizontal: 30.w),
      ),
    );
  }
}

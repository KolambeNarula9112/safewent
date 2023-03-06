import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/home/store/order_details/checkout.dart';
import 'package:softwent/home/store/order_details/select_address.dart';

import '../../../styles/styles.dart';

class OrderDetailsScreen extends StatefulWidget {
  const OrderDetailsScreen({Key? key}) : super(key: key);

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Details', style: heading5,),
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
          padding: EdgeInsets.all(5.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('My Cart', style: normalTextBold,),
              SizedBox(height: 3.h,),
              SizedBox(
                height: 30.w,
                width: 90.w,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: 30.w,
                      width: 30.w,
                      padding: const EdgeInsets.all(10),
                      margin: EdgeInsets.only(right: 2.w),
                      decoration: BoxDecoration(
                        color: background,
                        border: Border.all(color: gray9, width: 1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const ColoredBox(color: Color(0xFF123456),),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Gray Motorcycle Helmet', style: normalTextMedium,),
                        const Text('\$ 100.00', style: smallTextBold),
                        const Spacer(),
                        Row(
                          children: [
                            ElevatedButton(
                              onPressed: () {  },
                              style: ElevatedButton.styleFrom(
                                shape: const CircleBorder(),
                                backgroundColor: background,
                                elevation: 0,
                                side: const BorderSide(color: gray9),
                              ),
                              child: const Icon(Icons.remove, color: black,),
                            ),
                            const Text('1', style: normalTextMedium,),
                            ElevatedButton(
                              onPressed: () {  },
                              style: ElevatedButton.styleFrom(
                                shape: const CircleBorder(),
                                backgroundColor: background,
                                elevation: 0,
                                side: const BorderSide(color: gray9),
                              ),
                              child: const Icon(Icons.add, color: black,),
                            ),

                            ElevatedButton(
                              onPressed: () {  },
                              style: ElevatedButton.styleFrom(
                                shape: const CircleBorder(),
                                backgroundColor: cancel5,
                                elevation: 0,
                                side: const BorderSide(color: cancel1),
                              ),
                              child: const Icon(Icons.delete_outline, color: cancel1,),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 4.h,),
              const Text('Delivery Location', style: normalTextBold,),
              SizedBox(height: 2.h,),
              ListTile(
                leading: Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: gray9,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.pin_drop, color: primary1,),
                ),
                title: Text('3594 Oliver Street', style: normalTextMedium,),
                subtitle: Text('Fort Worth, TX 76118', style: smallTextMedium.copyWith(color: gray4),),
                trailing: IconButton(
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => SelectAddressScreen()));
                  },
                  icon: const Icon(Icons.chevron_right, color: black,),
                ),
              ),
              SizedBox(height: 2.h,),
              const Text('Coupon Code', style: normalTextBold,),
              SizedBox(height: 2.h,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 65.w,
                    height: 5.h,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: background,
                      border: Border.all(color: gray9, width: 1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextField(
                      style: smallTextMedium,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintStyle: smallTextRegular.copyWith(color: gray3),
                        hintText: 'Enter Coupon Code',
                      ),
                      keyboardType: TextInputType.emailAddress,
                      onSubmitted: (s) {
                      },
                    ),
                  ),
                  ElevatedButton(
                    onPressed:(){},
                    style: ElevatedButton.styleFrom(
                      shape: const StadiumBorder(),
                      backgroundColor: primary1,
                    ),
                    child: Text('Add', style: normalTextBold.copyWith(color: white),),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primary1,
        onPressed: () {
          Navigator.push(context,MaterialPageRoute(builder: (context) => CheckoutScreen()));
        },
        label : Text('Checkout', style: normalTextBold.copyWith(color: white),),
        extendedPadding: EdgeInsets.symmetric(horizontal: 30.w),
      ),
    );
  }
}
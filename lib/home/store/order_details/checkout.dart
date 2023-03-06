import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/home/store/order_details/order_placed.dart';

import '../../../styles/styles.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout', style: heading5,),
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
      body: Padding(
        padding: EdgeInsets.all(5.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Order Details',style: normalTextBold,),
            SizedBox(height: 2.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Amount', style: smallTextMedium,),
                Text('\$ 100', style: normalTextSemiBold,),
              ],
            ),
            SizedBox(height: 1.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Shipping Cost', style: smallTextMedium,),
                Text('\$ 10', style: normalTextSemiBold,),
              ],
            ),
            SizedBox(height: 1.h,),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Tax', style: smallTextMedium,),
                Text('\$ 20', style: normalTextSemiBold,),
              ],
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Coupon Code', style: smallTextMedium.copyWith(color: primary1),),
                Text('\$ 130', style: normalTextSemiBold.copyWith(color: primary1),),
              ],
            ),
            SizedBox(height: 1.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Sub Total', style: smallTextMedium,),
                Text('\$ 130', style: normalTextSemiBold,),
              ],
            ),

            const Divider(),
            SizedBox(height: 1.h,),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Total', style: smallTextSemiBold,),
                Text('\$ 130', style: largeTextBold,),
              ],
            ),
          ],
        ),

      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primary1,
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => OrderPlacedScreen()));
        },
        label : Text('Place Order', style: normalTextBold.copyWith(color: white),),
        extendedPadding: EdgeInsets.symmetric(horizontal: 30.w),
      ),
    );
  }
}

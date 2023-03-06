import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../styles/styles.dart';

class FAQScreen extends StatelessWidget {
  const FAQScreen({Key? key}) : super(key: key);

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
        title: const Text('FAQs', style: heading5,),
      ),
      backgroundColor: white,
      body: ListView.builder(
        shrinkWrap: true,
        itemCount: 10,
        itemBuilder: (context, index){
          return Container(
            width: 90.w,
            padding: EdgeInsets.all(5.w),
            margin: EdgeInsets.all(1.h),
            decoration: BoxDecoration(
              color: background,
              border: Border.all(color: gray10),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Que ${index+1} : ', style: normalTextSemiBold.copyWith(color: primary1),),
                    const Flexible(
                      child: Text(
                        'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
                        style: smallTextSemiBold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.h,),
                Text(
                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Morbi orci sem, fringilla in nulla venenatis, rutrum varius arcu. Praesent ac nulla sit amet nisl pretium pharetra ac sit amet nulla.',
                  style: extraSmallTextMedium.copyWith(color: gray4),
                ),
              ],
            ),
          );
        }),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/home/store/order_details/add_address.dart';

import '../../../styles/styles.dart';

class SelectAddressScreen extends StatefulWidget {
  const SelectAddressScreen({Key? key}) : super(key: key);

  @override
  State<SelectAddressScreen> createState() => _SelectAddressScreenState();
}

class _SelectAddressScreenState extends State<SelectAddressScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Address', style: heading5,),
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
          padding: EdgeInsets.only(top: 5.w, left: 5.w, right: 5.w, bottom: 10.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ElevatedButton.icon(
                onPressed:(){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => AddAddressScreen()));
                },
                icon: const Icon(Icons.add, color: primary1,),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary10,
                  side: const BorderSide(color: primary5),
                  elevation: 0,
                  shape: const StadiumBorder(),
                ),
                label: Text('Add Address', style: normalTextMedium.copyWith(color: primary1),),
              ),
              Flexible(
                child: ListView.builder(
                  itemCount: 2,
                  shrinkWrap: true,
                  itemBuilder: (context, i){
                    return Container(
                      padding: EdgeInsets.symmetric(vertical: 5.w),
                      decoration: const BoxDecoration(
                        border: Border(bottom: BorderSide(color: gray4, width: 1)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Radio(
                            value: 'a',
                            groupValue: 'b',
                            onChanged: (value) {},
                          ),
                          SizedBox(
                            width: 70.w,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Home Address', style: normalTextMedium,),
                                SizedBox(height: 1.h,),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(Icons.person),
                                    Flexible(child: Text('Shivank Thakur', style: smallTextMedium.copyWith(color: gray3),)),
                                  ],
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(Icons.pin_drop),
                                    Flexible(child: Text('HNo: 786, Yasnaya Polyana, Russia', style: smallTextMedium.copyWith(color: gray3),)),
                                  ],
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(Icons.phone),
                                    Text('+911234567890', style: smallTextMedium.copyWith(color: gray3),),
                                  ],
                                ),
                              ],
                            ),
                          ),

                        ],
                      ),
                    );
                  }
                ),
              ),

              // Container(
              //   padding: EdgeInsets.symmetric(vertical: 5.w),
              //   decoration: const BoxDecoration(
              //     border: Border(bottom: BorderSide(color: gray4, width: 1)),
              //   ),
              //   child: Row(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Radio(
              //         value: 'a',
              //         groupValue: 'b',
              //         onChanged: (value) {},
              //       ),
              //       SizedBox(
              //         width: 70.w,
              //         child: Column(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           children: [
              //             const Text('Home Address', style: normalTextMedium,),
              //             SizedBox(height: 1.h,),
              //             Row(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 const Icon(Icons.person),
              //                 Flexible(child: Text('Shivank Thakur', style: smallTextMedium.copyWith(color: gray3),)),
              //               ],
              //             ),
              //             Row(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 const Icon(Icons.pin_drop),
              //                 Flexible(child: Text('HNo: 786, Yasnaya Polyana, Russia', style: smallTextMedium.copyWith(color: gray3),)),
              //               ],
              //             ),
              //             Row(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 const Icon(Icons.phone),
              //                 Text('+911234567890', style: smallTextMedium.copyWith(color: gray3),),
              //               ],
              //             ),
              //           ],
              //         ),
              //       ),
              //
              //     ],
              //   ),
              // ),
              // Container(
              //   padding: EdgeInsets.symmetric(vertical: 5.w),
              //   decoration: const BoxDecoration(
              //     border: Border(bottom: BorderSide(color: gray4, width: 1)),
              //   ),
              //   child: Row(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Radio(
              //         value: 'a',
              //         groupValue: 'b',
              //         onChanged: (value) {},
              //       ),
              //       SizedBox(
              //         width: 70.w,
              //         child: Column(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           children: [
              //             const Text('Home Address', style: normalTextMedium,),
              //             SizedBox(height: 1.h,),
              //             Row(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 const Icon(Icons.person),
              //                 Flexible(child: Text('Shivank Thakur', style: smallTextMedium.copyWith(color: gray3),)),
              //               ],
              //             ),
              //             Row(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 const Icon(Icons.pin_drop),
              //                 Flexible(child: Text('HNo: 786, Yasnaya Polyana, Russia', style: smallTextMedium.copyWith(color: gray3),)),
              //               ],
              //             ),
              //             Row(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 const Icon(Icons.phone),
              //                 Text('+911234567890', style: smallTextMedium.copyWith(color: gray3),),
              //               ],
              //             ),
              //           ],
              //         ),
              //       ),
              //
              //     ],
              //   ),
              // ),
              // Container(
              //   padding: EdgeInsets.symmetric(vertical: 5.w),
              //   decoration: const BoxDecoration(
              //     border: Border(bottom: BorderSide(color: gray4, width: 1)),
              //   ),
              //   child: Row(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Radio(
              //         value: 'a',
              //         groupValue: 'b',
              //         onChanged: (value) {},
              //       ),
              //       SizedBox(
              //         width: 70.w,
              //         child: Column(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           children: [
              //             const Text('Home Address', style: normalTextMedium,),
              //             SizedBox(height: 1.h,),
              //             Row(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 const Icon(Icons.person),
              //                 Flexible(child: Text('Shivank Thakur', style: smallTextMedium.copyWith(color: gray3),)),
              //               ],
              //             ),
              //             Row(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 const Icon(Icons.pin_drop),
              //                 Flexible(child: Text('HNo: 786, Yasnaya Polyana, Russia', style: smallTextMedium.copyWith(color: gray3),)),
              //               ],
              //             ),
              //             Row(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 const Icon(Icons.phone),
              //                 Text('+911234567890', style: smallTextMedium.copyWith(color: gray3),),
              //               ],
              //             ),
              //           ],
              //         ),
              //       ),
              //
              //     ],
              //   ),
              // ),
              // Container(
              //   padding: EdgeInsets.symmetric(vertical: 5.w),
              //   decoration: const BoxDecoration(
              //     border: Border(bottom: BorderSide(color: gray4, width: 1)),
              //   ),
              //   child: Row(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Radio(
              //         value: 'a',
              //         groupValue: 'b',
              //         onChanged: (value) {},
              //       ),
              //       SizedBox(
              //         width: 70.w,
              //         child: Column(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           children: [
              //             const Text('Home Address', style: normalTextMedium,),
              //             SizedBox(height: 1.h,),
              //             Row(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 const Icon(Icons.person),
              //                 Flexible(child: Text('Shivank Thakur', style: smallTextMedium.copyWith(color: gray3),)),
              //               ],
              //             ),
              //             Row(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 const Icon(Icons.pin_drop),
              //                 Flexible(child: Text('HNo: 786, Yasnaya Polyana, Russia', style: smallTextMedium.copyWith(color: gray3),)),
              //               ],
              //             ),
              //             Row(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 const Icon(Icons.phone),
              //                 Text('+911234567890', style: smallTextMedium.copyWith(color: gray3),),
              //               ],
              //             ),
              //           ],
              //         ),
              //       ),
              //
              //     ],
              //   ),
              // ),
              // Container(
              //   padding: EdgeInsets.symmetric(vertical: 5.w),
              //   decoration: const BoxDecoration(
              //     border: Border(bottom: BorderSide(color: gray4, width: 1)),
              //   ),
              //   child: Row(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Radio(
              //         value: 'a',
              //         groupValue: 'b',
              //         onChanged: (value) {},
              //       ),
              //       SizedBox(
              //         width: 70.w,
              //         child: Column(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           children: [
              //             const Text('Home Address', style: normalTextMedium,),
              //             SizedBox(height: 1.h,),
              //             Row(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 const Icon(Icons.person),
              //                 Flexible(child: Text('Shivank Thakur', style: smallTextMedium.copyWith(color: gray3),)),
              //               ],
              //             ),
              //             Row(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 const Icon(Icons.pin_drop),
              //                 Flexible(child: Text('HNo: 786, Yasnaya Polyana, Russia', style: smallTextMedium.copyWith(color: gray3),)),
              //               ],
              //             ),
              //             Row(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 const Icon(Icons.phone),
              //                 Text('+911234567890', style: smallTextMedium.copyWith(color: gray3),),
              //               ],
              //             ),
              //           ],
              //         ),
              //       ),
              //
              //     ],
              //   ),
              // ),
            ],
          ),
        ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primary1,
        onPressed: () {},
        label : Text('Select', style: normalTextBold.copyWith(color: white),),
        extendedPadding: EdgeInsets.symmetric(horizontal: 30.w),
      ),
    );
  }
}
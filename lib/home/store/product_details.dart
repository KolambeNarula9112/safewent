import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/home/store/order_details/order_details.dart';
import 'package:softwent/styles/styles.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({Key? key}) : super(key: key);

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details', style: heading5,),
        backgroundColor: gray10,
        elevation: 0,
        leadingWidth: 30,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: gray3,),
          onPressed: (){
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(onPressed: (){}, icon: const Icon(Icons.search, color: gray1,)),
          IconButton(onPressed: (){}, icon: const Icon(Icons.favorite_border, color: gray1,)),
        ],
      ),
      backgroundColor: white,
      body: Column(
        children: [
          SizedBox(
            height: 88.h - AppBar().preferredSize.height,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    height: 40.h,
                    width: 100.w,
                    color: gray10,
                  ),
                  Container(
                    width: 100.w,
                    height: 10.h,
                    padding: EdgeInsets.symmetric(vertical: 1.h),
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    decoration: const BoxDecoration(
                        border: Border(bottom: BorderSide(
                          color: gray8,
                          width: 2
                        ),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Bike Cycling Shoes', style: largeTextBold),
                        Row(
                          children: [
                            const Icon(Icons.star, color: pending1,),
                            const Text('4.5', style: normalTextSemiBold,),
                            Text('(230)', style: smallTextMedium.copyWith(color: gray4)),
                            const Spacer(),
                            const Text('\$100.00', style: mediumTextBold,),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 100.w,
                    height: 10.h,
                    padding: EdgeInsets.symmetric(vertical: 1.h),
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(
                          color: gray8,
                          width: 2
                        ),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Color', style: normalTextSemiBold),
                        Row(
                          children: const [
                            Padding(
                              padding: EdgeInsets.all(2.0),
                              child: CircleAvatar(
                                backgroundColor: success1,
                                radius: 15,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(2.0),
                              child: CircleAvatar(
                                backgroundColor: pending1,
                                radius: 15,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(2.0),
                              child: CircleAvatar(
                                backgroundColor: cancel1,
                                radius: 15,
                              ),
                            ),
                          ],
                        ),

                      ],
                    ),
                  ),
                  Container(
                    width: 100.w,
                    // height: 10.h,
                    padding: EdgeInsets.symmetric(vertical: 1.h),
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: gray8,
                          width: 2
                        ),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Size', style: normalTextSemiBold),
                        Row(
                          children: [
                            Container(
                              height: 40,
                              width: 40,
                              margin: const EdgeInsets.only(right: 5),
                              decoration: BoxDecoration(
                                color: background,
                                border: Border.all(color: gray9, ),
                              ),
                              alignment: Alignment.center,
                              child: const Text('06', style: extraSmallTextSemiBold),
                            ),
                            Container(
                              height: 40,
                              width: 40,
                              margin: const EdgeInsets.only(right: 5),
                              decoration: BoxDecoration(
                                color: background,
                                border: Border.all(color: gray9, ),
                              ),
                              alignment: Alignment.center,
                              child: const Text('07', style: extraSmallTextSemiBold),
                            ),
                            Container(
                              height: 40,
                              width: 40,
                              margin: const EdgeInsets.only(right: 5),
                              decoration: BoxDecoration(
                                color: background,
                                border: Border.all(color: gray9, ),
                              ),
                              alignment: Alignment.center,
                              child: const Text('08', style: extraSmallTextSemiBold),
                            ),
                            Container(
                              height: 40,
                              width: 40,
                              margin: const EdgeInsets.only(right: 5),
                              decoration: BoxDecoration(
                                color: background,
                                border: Border.all(color: gray9, ),
                              ),
                              alignment: Alignment.center,
                              child: const Text('09', style: extraSmallTextSemiBold),
                            ),

                            const Spacer(),
                            SvgPicture.asset(
                              'assets/svg/ruler.svg',
                              height: 2.h,
                            ),
                            MaterialButton(
                              onPressed: (){
                              },
                              padding: EdgeInsets.zero,
                              child: Text(
                                'Size Chart',
                                style: smallTextMedium.copyWith(color: primary1, decoration: TextDecoration.underline),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 100.w,
                    padding: EdgeInsets.symmetric(vertical: 1.h),
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                            color: gray8,
                            width: 2
                        ),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Details', style: normalTextBold),
                        Text(
                          "There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don't look even slightly believable.",
                          style: smallTextRegular
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 100.w,
                    padding: EdgeInsets.symmetric(vertical: 1.h),
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                            color: gray8,
                            width: 2
                        ),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Material & Care', style: normalTextBold),
                        Text(
                          "There are many variations of passages of Lorem Ipsum available, but the majority have suffered",
                          style: smallTextRegular
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 100.w,
                    padding: EdgeInsets.symmetric(vertical: 1.h),
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: gray8,
                          width: 1
                        ),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Rating & Reviews', style: normalTextBold),
                        Row(
                          children: [
                            const Icon(Icons.star, color: pending1,),
                            const Text('4.5', style: mediumTextSemiBold,),
                            const Spacer(),
                            Text('2k Ratings & 322 Reviews', style: smallTextMedium.copyWith(color: gray4),),
                          ],
                        ),
                      ],
                    ),
                  ),
                  ListView.builder(
                    itemCount: 5,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index){
                      return Container(
                        width: 100.w,
                        padding: EdgeInsets.symmetric(vertical: 1.h),
                        margin: EdgeInsets.symmetric(horizontal: 3.w),
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                                color: gray8,
                                width: 1
                            ),
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const CircleAvatar(
                                  backgroundColor: pending1,
                                  radius: 20,
                                ),
                                SizedBox(width: 2.w,),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Floyd Miles', style: normalTextMedium,),
                                    Text('August 24, 2013', style: extraSmallTextMedium.copyWith(fontSize: 12, color: gray4),),
                                  ],
                                ),
                                const Spacer(),
                                RatingBar(
                                  initialRating: 3,
                                  direction: Axis.horizontal,
                                  allowHalfRating: true,
                                  itemCount: 5,
                                  itemSize: 20,
                                  ratingWidget: RatingWidget(
                                    full: const Icon(Icons.star, color: pending1,),
                                    half: const Icon(Icons.star_half, color: pending1),
                                    empty: const Icon(Icons.star_border, color: pending1),
                                  ),
                                  itemPadding: EdgeInsets.zero,
                                  onRatingUpdate: (rating) {},
                                ),
                              ],
                            ),
                            SizedBox(height: 1.h,),
                            const Text(
                              "There are many variations of passages of Lorem Ipsum available, but the majority have suffered",
                              style: extraSmallTextRegular,
                            ),
                          ],
                        ),
                      );
                    }
                  ),
                  // Container(
                  //   width: 100.w,
                  //   padding: EdgeInsets.symmetric(vertical: 1.h),
                  //   margin: EdgeInsets.symmetric(horizontal: 3.w),
                  //   decoration: const BoxDecoration(
                  //     border: Border(
                  //       bottom: BorderSide(
                  //           color: gray8,
                  //           width: 1
                  //       ),
                  //     ),
                  //   ),
                  //   child: Column(
                  //     children: [
                  //       Row(
                  //         children: [
                  //           const CircleAvatar(
                  //             backgroundColor: pending1,
                  //             radius: 20,
                  //           ),
                  //           SizedBox(width: 2.w,),
                  //           Column(
                  //             crossAxisAlignment: CrossAxisAlignment.start,
                  //             children: [
                  //               const Text('Floyd Miles', style: normalTextMedium,),
                  //               Text('August 24, 2013', style: extraSmallTextMedium.copyWith(fontSize: 12, color: gray4),),
                  //             ],
                  //           ),
                  //           const Spacer(),
                  //           RatingBar(
                  //             initialRating: 3,
                  //             direction: Axis.horizontal,
                  //             allowHalfRating: true,
                  //             itemCount: 5,
                  //             itemSize: 20,
                  //             ratingWidget: RatingWidget(
                  //               full: const Icon(Icons.star, color: pending1,),
                  //               half: const Icon(Icons.star_half, color: pending1),
                  //               empty: const Icon(Icons.star_border, color: pending1),
                  //             ),
                  //             itemPadding: EdgeInsets.zero,
                  //             onRatingUpdate: (rating) {
                  //             },
                  //           ),
                  //         ],
                  //       ),
                  //       SizedBox(height: 1.h,),
                  //       const Text(
                  //         "There are many variations of passages of Lorem Ipsum available, but the majority have suffered",
                  //         style: extraSmallTextRegular,
                  //       ),
                  //     ],
                  //   ),
                  // ),




                  // Container(
                  //   width: 100.w,
                  //   // height: 10.h,
                  //   padding: EdgeInsets.symmetric(vertical: 1.h),
                  //   margin: EdgeInsets.symmetric(horizontal: 3.w),
                  //   decoration: const BoxDecoration(
                  //     border: Border(
                  //       bottom: BorderSide(
                  //           color: gray8,
                  //           width: 2
                  //       ),
                  //     ),
                  //   ),
                  // ),

                ],
              ),
            ),
          ),
          const Spacer(),
          Container(
            height: 8.h,
            width: 100.w,
            decoration: const BoxDecoration(
              color: white,
              boxShadow: [
                BoxShadow(
                color: gray8,
                offset: Offset(0,-8),
                  blurRadius: 72
              )
              ]
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                const SizedBox(width: 20,),
                Expanded(
                  child: ElevatedButton(
                    onPressed: (){},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary7,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      elevation: 0,
                    ),
                    child: Text('Add to Cart', style: normalTextBold.copyWith(color: primary1)),
                  ),
                ),
                const SizedBox(width: 20,),
                Expanded(
                  child: ElevatedButton(
                      onPressed: (){
                        Navigator.push(
                            context, MaterialPageRoute(
                            builder: (context) => const OrderDetailsScreen()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary1,
                        shape: const StadiumBorder(),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        textStyle: normalTextBold.copyWith(color: white),
                        elevation: 0,
                      ),
                      child: const Text('Buy Now')
                  ),
                ),
                const SizedBox(width: 20,),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/home/orders/display_order_details.dart';
import 'package:softwent/models/store/my_orders_model.dart';

import '../../api/api_calls.dart';
import '../../api/api_urls.dart';
import '../../constants/constants.dart';
import '../../styles/styles.dart';

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({Key? key}) : super(key: key);

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {
  TextEditingController searchFor = TextEditingController();

  late MyOrdersModel myOrders;

  @override
  void initState() {
    getMyOrders();
    super.initState();
  }

  @override
  void dispose() {
    searchFor.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        leadingWidth: 8.w,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'My Orders',
          style: heading5,
        ),
      ),
      backgroundColor: white,
      body: Column(
        children: [
          // Container(
          //   width: 90.w,
          //   height: 6.h,
          //   margin: EdgeInsets.symmetric(vertical: 2.h, horizontal: 5.w),
          //   padding: const EdgeInsets.all(5),
          //   decoration: BoxDecoration(
          //     color: background,
          //     border: Border.all(color: gray9, width: 1),
          //     borderRadius: BorderRadius.circular(32),
          //   ),
          //   child: Row(
          //     children: [
          //       SizedBox(width: 2.w,),
          //       SizedBox(
          //         height: 6.h,
          //         width: 68.w,
          //         child: TextField(
          //           controller: searchFor,
          //           style: smallTextMedium,
          //           decoration: InputDecoration(
          //             border: InputBorder.none,
          //             hintStyle: smallTextRegular.copyWith(color: gray3),
          //             hintText: 'Search Products',
          //             icon: const Icon(Icons.search),
          //           ),
          //           keyboardType: TextInputType.emailAddress,
          //           onSubmitted: (s) {
          //             searchFor.text = s;
          //           },
          //         ),
          //       ),
          //       const Spacer(),
          //       ElevatedButton(
          //         onPressed: () { print(Constants.tokenVal); },
          //         style: ElevatedButton.styleFrom(
          //           shape: const CircleBorder(),
          //           backgroundColor: primary1,
          //         ),
          //         child: const Icon(Icons.filter_alt_outlined, color: white,),
          //       ),
          //     ],
          //   ),
          // ),

          FutureBuilder<MyOrdersModel>(
              future: getMyOrders(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text(snapshot.error.toString()));
                } else if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (snapshot.hasData) {
                  if (snapshot.data?.status == 'Success') {
                    if (snapshot.data!.orders.isEmpty) {
                      return const Center(child: Text('NO ORDERS AVAILABLE'));
                    }
                    return Flexible(
                      child: ListView.separated(
                        shrinkWrap: true,
                        padding: const EdgeInsets.all(10),
                        itemCount: snapshot.data!.orders.length,
                        itemBuilder: (context, onum) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Order No.: ${snapshot.data!.orders[onum].ordernumber}",
                                style: normalTextBold,
                                textAlign: TextAlign.left,
                              ),
                              Text(
                                " Rs. ${snapshot.data!.orders[onum].orderAmount}",
                                style: extraSmallTextRegular,
                                textAlign: TextAlign.left,
                              ),
                              Text(
                                " Status : ${snapshot.data!.orders[onum].status}",
                                style: extraSmallTextRegular,
                                textAlign: TextAlign.left,
                              ),
                              const Divider(color: primary1),
                              ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: snapshot
                                      .data!.orders[onum].products.length,
                                  itemBuilder: (context, pnum) {
                                    return Container(
                                      height: 27.w,
                                      width: 94.w,
                                      padding:
                                          EdgeInsets.symmetric(vertical: 1.w),
                                      margin:
                                          EdgeInsets.symmetric(horizontal: 3.w),
                                      decoration: const BoxDecoration(
                                          border: Border(
                                              bottom: BorderSide(
                                                  color: gray8, width: 1))),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: 25.w,
                                            height: 25.w,
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                                color: gray10,
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                border:
                                                    Border.all(color: gray9)),
                                            child: Image.network(
                                              Constants.baseMediaURL +
                                                  snapshot.data!.orders[onum]
                                                      .products[pnum].images,
                                              errorBuilder: (context, object,
                                                  stackTrace) {
                                                return Image.asset(
                                                    'assets/images/logo.png');
                                              },
                                            ),
                                          ),
                                          SizedBox(width: 3.w),
                                          SizedBox(
                                            width: 50.w,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  snapshot.data!.orders[onum]
                                                      .products[pnum].name,
                                                  style: normalTextMedium,
                                                  maxLines: 1,
                                                  overflow: TextOverflow.clip,
                                                ),
                                                Text(
                                                    'Rs. ${snapshot.data!.orders[onum].products[pnum].discountedPrice}',
                                                    style: smallTextBold),
                                                Text(
                                                  snapshot
                                                      .data!
                                                      .orders[onum]
                                                      .products[pnum]
                                                      .description,
                                                  maxLines: 5,
                                                  style: smallTextRegular,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),

                                                // Text('Qty : ${snapshot.data!.orders[onum].products[pnum].}', style: smallTextSemiBold),
                                                const Spacer(),
                                                // Text.rich(
                                                //   TextSpan(
                                                //       text: 'Estimated Delivery on ',
                                                //       style: extraSmallTextMedium,
                                                //       children: [
                                                //         TextSpan(
                                                //           text: '12 Feb',
                                                //           style: extraSmallTextMedium.copyWith(color: primary1),
                                                //         ),
                                                //       ]
                                                //   ),
                                                // ),
                                              ],
                                            ),
                                          ),
                                          const Spacer(),
                                          // SizedBox(
                                          //   width: 10.w,
                                          //   child: IconButton(
                                          //     onPressed: () {
                                          //       Navigator.push(
                                          //           context,
                                          //           MaterialPageRoute(
                                          //               builder: (context) =>
                                          //                   const OrderDetailsScreen()));
                                          //     },
                                          //     icon: const Icon(
                                          //         Icons.chevron_right),
                                          //   ),
                                          // ),
                                        ],
                                      ),
                                    );
                                  }),
                            ],
                          );
                        },
                        separatorBuilder: (BuildContext context, int index) {
                          return const Divider(
                            color: primary1,
                            height: 10,
                            thickness: 2,
                          );
                        },
                      ),
                    );
                  }
                  return const Center(child: Text('SOMETHING WENT WRONG.'));
                } else {
                  return const Center(child: Text('SOMETHING WENT WRONG.'));
                }
              }),
        ],
      ),
    );
  }

  Future<MyOrdersModel> getMyOrders() async {
    APICalls apiCalls = APICalls(path: myOrderURL, body: {});
    await apiCalls.getData().then((response) {
      if (response != null && response.containsKey('status')) {
        if (response['status'] == 'Success') {
          log(response.toString());
          if (response.isNotEmpty) {
            myOrders = MyOrdersModel.fromJSON(json: response);
          }
        }
      }
    });
    return myOrders;
  }
}

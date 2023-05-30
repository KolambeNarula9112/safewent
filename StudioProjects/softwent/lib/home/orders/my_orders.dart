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
          icon: const Icon(Icons.arrow_back, color: black,),
          onPressed: (){
            Navigator.pop(context);
          },
        ),
        title: const Text('My Orders', style: heading5,),
      ),
      backgroundColor: white,
      body: Column(
        children: [
          Container(
            width: 90.w,
            height: 6.h,
            margin: EdgeInsets.symmetric(vertical: 2.h, horizontal: 5.w),
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: background,
              border: Border.all(color: gray9, width: 1),
              borderRadius: BorderRadius.circular(32),
            ),
            child: Row(
              children: [
                SizedBox(width: 2.w,),
                SizedBox(
                  height: 6.h,
                  width: 68.w,
                  child: TextField(
                    controller: searchFor,
                    style: smallTextMedium,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintStyle: smallTextRegular.copyWith(color: gray3),
                      hintText: 'Search Products',
                      icon: const Icon(Icons.search),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    onSubmitted: (s) {
                      searchFor.text = s;
                    },
                  ),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () { print(Constants.tokenVal); },
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    backgroundColor: primary1,
                  ),
                  child: const Icon(Icons.filter_alt_outlined, color: white,),
                ),
              ],
            ),
          ),

          FutureBuilder<MyOrdersModel>(
            future: getMyOrders(),
            builder:(context, snapshot){
              if (snapshot.hasError){
                return Center(
                    child: Text(snapshot.error.toString())
                );
              }
              else if (!snapshot.hasData){
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              else if (snapshot.hasData){
                if (snapshot.data?.status == 'Success'){
                  if (snapshot.data!.productList.isEmpty){
                    return const Center(
                        child: Text('NO ORDERS AVAILABLE')
                    );
                  }
                  return Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: snapshot.data?.productList.length,
                      itemBuilder: (context, index){
                        return Container(
                          height: 35.w,
                          width: 94.w,
                          padding: EdgeInsets.symmetric(vertical: 5.w),
                          margin: EdgeInsets.symmetric(horizontal: 3.w),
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
                                  onPressed: (){
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => const OrderDetailsScreen()));
                                  },
                                  icon: const Icon(Icons.chevron_right),

                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                }
                return const Center(
                    child: Text('SOMETHING WENT WRONG.')
                );
              }
              else {
                return const Center(
                    child: Text('SOMETHING WENT WRONG.')
                );
              }
            }
          ),


        ],
      ),
    );
  }

  Future<MyOrdersModel> getMyOrders()async{
    APICalls apiCalls = APICalls(path: myOrderURL, body: {});
    await apiCalls.getData().then((response) {
      if (response != null && response.containsKey('status')){
        if (response['status'] == 'Success'){
          log(response.toString());
          if (response.isNotEmpty){
            myOrders = MyOrdersModel.fromJSON(json: response);
          }
        }
      }
    });
    return myOrders;
  }

}
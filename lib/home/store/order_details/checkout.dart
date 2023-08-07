import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/home/store/order_details/order_placed.dart';
import 'package:http/http.dart' as http;
import '../../../api/api_calls.dart';
import '../../../api/api_urls.dart';
import '../../../constants/constants.dart';
import '../../../styles/styles.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({
    Key? key,
    required this.amount,
    required this.shippingCost,
    required this.discount,
    required this.productsList,
    required this.address,
  }) : super(key: key);

  final int amount;
  final int shippingCost;
  final int discount;
  final List<String> productsList;
  final String address;

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  // late Razorpay _razorpay;
  //
  // String transactionID = '';

  @override
  void initState() {
    // // TODO: implement initState
    // _razorpay = Razorpay();
    // _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    // _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    // _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
    super.initState();
  }

  // void _handlePaymentSuccess(PaymentSuccessResponse response) async {
  //   print("paymentId : ${response.paymentId}");
  //   print("orderID: ${response.orderId}");
  //   print("signature: ${response.signature}");
  //   await createOrder().then((orderCreated) async{
  //     if(orderCreated){
  //       await clearCart().then((cleared) {
  //         if (cleared){
  //           ScaffoldMessenger.of(context).showSnackBar(
  //               const SnackBar(content: Text('Order Confirmed. Payment Recieved. Cart Cleared'), backgroundColor: cancel1,));
  //           Navigator.pop(context);
  //           Navigator.pop(context);
  //         }
  //       });
  //     }
  //
  //   });
  //
  // }
  //
  // void _handlePaymentError(PaymentFailureResponse response) {
  //   print("ERROR: ${response.code} - ${response.message != null ? response.message! : ''}");
  //   ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text('Something went Wrong. Please try again later'), backgroundColor: success1,));
  // }
  //
  // void _handleExternalWallet(PaymentFailureResponse response) {
  //   print("EXTERNAL WALLET : ${response.message}");
  // }

  @override
  Widget build(BuildContext context) {
    int tax = (0.18 * widget.amount).ceil();
    int total = widget.amount + widget.shippingCost + tax - widget.discount;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Checkout',
          style: heading5,
        ),
        backgroundColor: gray10,
        elevation: 0,
        leadingWidth: 30,
        leading: IconButton(
          icon: const Icon(
            Icons.chevron_left,
            color: gray3,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(5.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Order Details',
              style: normalTextBold,
            ),
            SizedBox(
              height: 2.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Amount',
                  style: smallTextMedium,
                ),
                Text(
                  'Rs ${widget.amount}',
                  style: normalTextSemiBold,
                ),
              ],
            ),
            SizedBox(
              height: 1.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Shipping Cost',
                  style: smallTextMedium,
                ),
                Text(
                  'Rs. ${widget.shippingCost}',
                  style: normalTextSemiBold,
                ),
              ],
            ),
            SizedBox(
              height: 1.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Tax',
                  style: smallTextMedium,
                ),
                Text(
                  'Rs. $tax',
                  style: normalTextSemiBold,
                ),
              ],
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Coupon Code',
                  style: smallTextMedium.copyWith(color: primary1),
                ),
                Text(
                  '- Rs ${widget.discount}',
                  style: normalTextSemiBold.copyWith(color: primary1),
                ),
              ],
            ),
            const Divider(),
            SizedBox(
              height: 1.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total',
                  style: smallTextSemiBold,
                ),
                Text(
                  'Rs. $total',
                  style: largeTextBold,
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primary1,
        onPressed: () async {
          await createTransaction(total: total).then((trxID) async {
            if (trxID != '') {
              // transactionID = trxID;
              // print('transactionID: $transactionID');

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Transaction Request Created Successfully'),
                  backgroundColor: success1,
                ),
              );
              await createOrder(trxID).then((orderCreated) async {
                if (orderCreated) {
                  await clearCart().then((cleared) {
                    if (cleared) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text(
                            'Order Confirmed. Payment Recieved. Cart Cleared'),
                        backgroundColor: cancel1,
                      ));
                      Navigator.pop(context);
                      Navigator.pop(context);
                    }
                  });
                }
              });

              // await opencheck(total);
              // Navigator.push(context, MaterialPageRoute(builder: (context) => OrderPlacedScreen()));
            } else {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text('Something went Wrong. Please try again later'),
                backgroundColor: cancel1,
              ));
            }
          });
        },
        label: Text(
          'Place Order',
          style: normalTextBold.copyWith(color: white),
        ),
        extendedPadding: EdgeInsets.symmetric(horizontal: 30.w),
      ),
    );
  }

  // Future<void> opencheck(int total) async {
  //   var data = {
  //     "amount": (total * 100).toInt().toString(),
  //     "currency": "INR",
  //     "receipt": "rcptid_11",
  //   };
  //   String username = 'rzp_test_7kmGcQMmAYNHNz';
  //   String password = 'e28QGirfeM2aWL7lM0NLqvMB';
  //   String basicAuth =
  //       'Basic ${base64Encode(utf8.encode('$username:$password'))}';
  //   var url = Uri.parse("https://api.razorpay.com/v1/orders");
  //
  //   var response = await http.post(
  //     url,
  //     headers: <String, String>{'authorization': basicAuth},
  //     body: data,
  //   );
  //
  //   print('razorpay opencheck response : ${response.body}');
  //   print('razorpay opencheck statuscode : ${response.statusCode}');
  //
  //   var datarespose = jsonDecode(response.body);
  //
  //   if (response.statusCode == 200) {
  //     await openCheckout(total,datarespose['id']);
  //   } else {
  //     print(datarespose['error']['description']);
  //   }
  // }
  //
  // Future<void> openCheckout(int total, String id) async {
  //   var options = {
  //     'key': 'rzp_test_7kmGcQMmAYNHNz',
  //     'amount': total*100,
  //     'name': 'User : ${Constants.nameVal}',
  //     'order_id': id,//DateTime.now().toString(),
  //     'description': 'Test description',
  //     'timeout': 300, // in seconds
  //     'prefill': {'contact': Constants.phoneVal, 'email': Constants.emailVal},
  //     'external' : {
  //       'wallets' : [
  //         'paytm', 'phonepe',
  //       ]
  //     }
  //   };
  //   try {
  //     _razorpay.open(options);
  //   } catch (e) {
  //     print('Error:$e');
  //   }
  // }

  Future<String> createTransaction(
      {required int total, String couponCode = ''}) async {
    Map<String, dynamic> createTransactionbody;
    if (couponCode.isNotEmpty) {
      createTransactionbody = {
        "productsList": widget.productsList,
        "amount": total,
        'couponCode': couponCode,
      };
    } else {
      createTransactionbody = {
        "productsList": widget.productsList,
        "amount": total,
      };
    }
    APICalls apiCalls =
        APICalls(path: transactionURL, body: createTransactionbody);
    try {
      var response = await apiCalls.postData();
      print('CREATE TRANSACTION RESPONSE: ${response!['data']['_id']}');
      if (response.isNotEmpty ?? false) {
        print('1');
        if (response.containsKey('data')) {
          print(2);
          if (response['data'] != null) {
            print(3);
            if (response['data'].containsKey('_id')) {
              print(4);
              if (response['data']['_id'] != null) {
                print(5);
                return response['data']['_id'];
              }
              return '';
            }
            return '';
          }
          return '';
        }
        return '';
      }
      return '';
    } catch (e) {
      print('Exception while calling CREATE TRANSACTION API : $e');
    }
    return '';
  }

  Future<bool> clearCart() async {
    bool cleared = false;

    Map<String, dynamic> clearCartBody = {
      'userid': Constants.userIDVal,
      'products': [],
    };
    APICalls apiCalls = APICalls(
      path: cartURL,
      body: clearCartBody,
    );
    try {
      Map<String, dynamic>? response = await apiCalls.postData();
      print('add cart response : $response');
      cleared = response!['status'] == 'Success';
    } catch (e) {
      print('Exception while calling ADD TO CART API: $e');
    }
    return cleared;
  }

  Future<bool> createOrder(String trxID) async {
    bool orderCreated = false;
    Map<String, dynamic> body = {
      'productList': widget.productsList,
      'transactionid': trxID,
      'orderAmount': widget.amount.toString(),
      'shippingAddressId': widget.address,
      'customerId': Constants.userIDVal
    };
    APICalls apiCalls = APICalls(path: orderURL, body: body);
    try {
      var response = await apiCalls.postData();
      print('CREATE ORDER RESPONSE : $response');

      if (response != null && response.isNotEmpty) {
        orderCreated = response['status'] == 'Success';
      }
    } catch (e) {
      print('CREATE ORDER ERROR: $e');
    }

    return orderCreated;
  }
}

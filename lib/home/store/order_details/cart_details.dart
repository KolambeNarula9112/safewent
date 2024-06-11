import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/constants/constants.dart';
import 'package:softwent/home/store/order_details/checkout.dart';
import 'package:softwent/home/store/order_details/select_address.dart';
import 'package:softwent/models/store/get_address_model.dart';

import '../../../api/api_calls.dart';
import '../../../api/api_urls.dart';
import '../../../models/store/cart_model.dart';
import '../../../models/store/product_model.dart';
import '../../../styles/styles.dart';

class CartDetailsScreen extends StatefulWidget {
  CartDetailsScreen({Key? key, required this.cart}) : super(key: key);
  CartModel cart;

  @override
  State<CartDetailsScreen> createState() => _CartDetailsScreenState();
}

class _CartDetailsScreenState extends State<CartDetailsScreen> {
  bool productsFetched = false;
  bool addressesFetched = false;

  List<String> productNames = [];
  List<String?> productImage = [];
  List<String> productCost = [];

  late GetAddressModel addresses;
  GetAddressData? selectedAddress;

  @override
  void initState() {
    super.initState();
    fetchProducts();
    getAddresses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Cart Details',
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
      body: SingleChildScrollView(
        child: Padding(
          padding:
              EdgeInsets.only(left: 5.w, right: 5.w, top: 5.w, bottom: 10.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'My Cart',
                style: normalTextBold,
              ),
              SizedBox(
                height: 3.h,
              ),
              productsFetched
                  ? widget.cart.data.products.isEmpty
                      ? const Center(
                          child: Text(
                            'Your cart is empty',
                            style: normalTextMedium,
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: widget.cart.data.products.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.symmetric(vertical: 1.h),
                              child: SizedBox(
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
                                          border: Border.all(
                                              color: gray9, width: 1),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Image.network(
                                          Constants.baseMediaURL +
                                              productImage[index]!,
                                          fit: BoxFit.cover,
                                        )),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          productNames[index],
                                          style: normalTextMedium,
                                        ),
                                        Text('Rs. ${productCost[index]}',
                                            style: smallTextBold),
                                        const Spacer(),
                                        Row(
                                          children: [
                                            ElevatedButton(
                                              onPressed: () {
                                                setState(() {
                                                  if (int.tryParse(widget
                                                          .cart
                                                          .data
                                                          .products[index]
                                                          .qty)! >
                                                      1) {
                                                    widget
                                                        .cart
                                                        .data
                                                        .products[index]
                                                        .qty = (int.tryParse(
                                                                widget
                                                                    .cart
                                                                    .data
                                                                    .products[
                                                                        index]
                                                                    .qty)! -
                                                            1)
                                                        .toString();
                                                  }
                                                });
                                              },
                                              style: ElevatedButton.styleFrom(
                                                shape: const CircleBorder(),
                                                backgroundColor: background,
                                                elevation: 0,
                                                side: const BorderSide(
                                                    color: gray9),
                                              ),
                                              child: const Icon(
                                                Icons.remove,
                                                color: black,
                                              ),
                                            ),
                                            Text(
                                              widget.cart.data.products[index]
                                                  .qty,
                                              style: normalTextMedium,
                                            ),
                                            ElevatedButton(
                                              onPressed: () {
                                                setState(() {
                                                  widget.cart.data
                                                          .products[index].qty =
                                                      (int.tryParse(widget
                                                                  .cart
                                                                  .data
                                                                  .products[
                                                                      index]
                                                                  .qty)! +
                                                              1)
                                                          .toString();
                                                });
                                              },
                                              style: ElevatedButton.styleFrom(
                                                shape: const CircleBorder(),
                                                backgroundColor: background,
                                                elevation: 0,
                                                side: const BorderSide(
                                                    color: gray9),
                                              ),
                                              child: const Icon(
                                                Icons.add,
                                                color: black,
                                              ),
                                            ),
                                            ElevatedButton(
                                              onPressed: () {
                                                setState(() {
                                                  widget.cart.data.products
                                                      .removeAt(index);
                                                  productNames.removeAt(index);
                                                  productCost.removeAt(index);
                                                  productImage.removeAt(index);
                                                });
                                              },
                                              style: ElevatedButton.styleFrom(
                                                shape: const CircleBorder(),
                                                backgroundColor: cancel5,
                                                elevation: 0,
                                                side: const BorderSide(
                                                    color: cancel1),
                                              ),
                                              child: const Icon(
                                                Icons.delete_outline,
                                                color: cancel1,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          })
                  : const CircularProgressIndicator(),
              SizedBox(
                height: 4.h,
              ),
              const Text(
                'Delivery Location',
                style: normalTextBold,
              ),
              SizedBox(
                height: 2.h,
              ),
              addressesFetched
                  ? addresses.data.isNotEmpty
                      ? ListTile(
                          leading: Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              color: gray9,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.pin_drop,
                              color: primary1,
                            ),
                          ),
                          title: Text(
                            selectedAddress?.streetAdd ?? '',
                            style: normalTextMedium,
                          ),
                          subtitle: Text(
                            '${selectedAddress?.city}, ${selectedAddress?.state}',
                            style: smallTextMedium.copyWith(color: gray4),
                          ),
                          trailing: IconButton(
                            onPressed: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SelectAddressScreen(
                                    addresses: addresses,
                                  ),
                                ),
                              ).then((address) {
                                if (address != null) {
                                  setState(() {
                                    selectedAddress = address;
                                  });
                                }
                              });
                            },
                            icon: const Icon(
                              Icons.chevron_right,
                              color: black,
                            ),
                          ),
                        )
                      : ListTile(
                          leading: Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              color: gray9,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.pin_drop,
                              color: primary1,
                            ),
                          ),
                          title: const Text(
                            'No Address Found',
                            style: normalTextMedium,
                          ),
                          subtitle: Text(
                            'Add an Address for Delivery',
                            style: smallTextMedium.copyWith(color: gray4),
                          ),
                          trailing: IconButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => SelectAddressScreen(
                                            addresses: addresses,
                                          )));
                            },
                            icon: const Icon(
                              Icons.chevron_right,
                              color: black,
                            ),
                          ),
                        )
                  : const CircularProgressIndicator(),
              SizedBox(
                height: 2.h,
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primary1,
        elevation: 0,
        onPressed: () {
          int amount = 0;
          for (int i = 0; i < productCost.length; i++) {
            amount += int.tryParse(productCost[i])! *
                int.tryParse(widget.cart.data.products[i].qty)!;
          }
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => CheckoutScreen(
                        amount: amount,
                        shippingCost: 0,
                        discount: 0,
                        productsList: List.generate(
                            widget.cart.data.products.length, (index) {
                          return widget.cart.data.products[index].id;
                        }),
                        address: selectedAddress?.id ?? '',
                      )));
        },
        label: Text(
          'Checkout',
          style: normalTextBold.copyWith(color: white),
        ),
        extendedPadding: EdgeInsets.symmetric(horizontal: 30.w),
      ),
    );
  }

 Future<void> fetchProducts() async {
  APICalls apiCalls = APICalls(path: producesURL, body: {});

  try {
    var response = await apiCalls.getData();
    print('Products response: $response'); // Printing the response

    if (response != null) {
      print('Response body: ${response['body']}'); // Printing the response body

      var responseBody = response['body']; // Extracting the body from the response
      if (responseBody != null) {
        print('Response body data: ${responseBody['data']}'); // Printing the response body data
        var productsData = responseBody['data']; // Extracting the product data
        if (productsData != null) {
          // Clear the lists before populating them with new data
          productNames.clear();
          productImage.clear();
          productCost.clear();

          // Iterating over the products and populating the lists
          for (var product in productsData) {
            productNames.add(product['name']);
            productImage.add(product['images'][0]); // Assuming the first image is used
            String price = product['price'].toString(); // Parsing as string
            String discountedPrice = product['discountedPrice'].toString(); // Parsing as string
            productCost.add((int.parse(discountedPrice) < int.parse(price)
                    ? int.parse(discountedPrice)
                    : int.parse(price))
                .toString());
          }

          print('Parsed product requests: $productNames, $productImage, $productCost');
          // print('Number of products in the cart: ${widget.cart.data.products.length}');
        }
      }
    }
  } catch (e) {
    print('Exception while calling GET PRODUCTS API: $e');
  }
  if (mounted) {
    setState(() {
      productsFetched = true;
    });
  }
}



  Future<void> getAddresses() async {
    APICalls apiCalls = APICalls(path: myaddressesURL, body: {});
    try {
      var response = await apiCalls.getData();
      // print('GET ADDRESSES : $response');
      if (response != null) {
        addresses = GetAddressModel.fromJSON(json: response);
        if (addresses.data.isNotEmpty) {
          selectedAddress = addresses.data[0];
        }
        if (mounted) {
          setState(() {
            addressesFetched = true;
          });
        }
      }
    } catch (e) {
      print('Exception while calling GET ADDRESS API: $e');
    }
  }
}

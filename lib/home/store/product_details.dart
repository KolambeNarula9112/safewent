import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/constants/utils.dart';
import 'package:softwent/home/store/order_details/cart_details.dart';
import 'package:softwent/styles/styles.dart';

import '../../api/api_calls.dart';
import '../../api/api_urls.dart';
import '../../constants/constants.dart';
import '../../models/store/cart_model.dart';
import '../../models/store/product_model.dart';
import 'package:badges/badges.dart' as badges;

class ProductDetailsScreen extends StatefulWidget {
  Product product;
  ProductDetailsScreen(this.product, {Key? key}) : super(key: key);

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  late CartModel updatedCart;

  String getAverageReview(Product prod) {
    double val = 0;
    for (int i = 0; i < prod.reviews.length; i++) {
      val += double.parse(prod.reviews[i].starRating);
    }
    if (prod.reviews.isNotEmpty) val /= prod.reviews.length;

    return val.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Product Details',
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
        actions: [
          // IconButton(
          //     onPressed: () {
          //       Constants.show();
          //     },
          //     icon: const Icon(
          //       Icons.favorite_border,
          //       color: gray1,
          //     )),
          if (Constants.itemsInCart > 0)
            badges.Badge(
              showBadge: Constants.itemsInCart > 0,
              position: badges.BadgePosition.topEnd(top: 0, end: 0),
              badgeContent: Text(
                Constants.itemsInCart.toString(),
                style: TextStyle(color: white),
              ),
              child: IconButton(
                onPressed: () async {
                  await getCart().then((cart) {
                    Constants.itemsInCart = cart.data.products.length;
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                CartDetailsScreen(cart: cart)));
                  });
                },
                icon: const Icon(Icons.shopping_cart, color: black, size: 20),
              ),
            ),
          SizedBox(
            width: 10,
          ),
        ],
      ),
      backgroundColor: white,
      body: Column(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: 40.h,
                  width: 100.w,
                  color: gray10,
                  child: CarouselSlider(
                    options: CarouselOptions(
                        viewportFraction: 1, autoPlay: true, height: 20.h),
                    items: widget.product.images
                        .map((e) => Image.network(Constants.baseMediaURL + e))
                        .toList(),
                  ),
                ),
                Container(
                  width: 100.w,
                  height: 10.h,
                  padding: EdgeInsets.symmetric(vertical: 1.h),
                  margin: EdgeInsets.symmetric(horizontal: 3.w),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: gray8, width: 2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(widget.product.name, style: largeTextBold),
                      Row(
                        children: [
                          if (double.parse(widget.product.price) >
                              double.parse(widget.product.discountedPrice))
                            Row(
                              children: [
                                Text('₹ ${widget.product.price}',
                                    style: smallTextBold.copyWith(
                                        decoration: TextDecoration.lineThrough,
                                        color: const Color(0xff747577))),
                                const SizedBox(
                                  width: 8,
                                ),
                                Text('₹ ${widget.product.discountedPrice}',
                                    style: smallTextBold),
                              ],
                            )
                          else
                            Text('₹ ${widget.product.discountedPrice}',
                                style: smallTextBold)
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
                      bottom: BorderSide(color: gray8, width: 2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Details', style: normalTextBold),
                      Text(widget.product.description, style: smallTextRegular),
                    ],
                  ),
                ),
                Container(
                  width: 100.w,
                  padding: EdgeInsets.symmetric(vertical: 1.h),
                  margin: EdgeInsets.symmetric(horizontal: 3.w),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: gray8, width: 1),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Rating & Reviews', style: normalTextBold),
                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: pending1,
                          ),
                          Text(
                            getAverageReview(widget.product),
                            style: mediumTextSemiBold,
                          ),
                          const Spacer(),
                          Text(
                            '${widget.product.reviews.length} Ratings & Reviews',
                            style: smallTextMedium.copyWith(color: gray4),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                ListView.builder(
                    itemCount: widget.product.reviews.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Container(
                        width: 100.w,
                        padding: EdgeInsets.symmetric(vertical: 1.h),
                        margin: EdgeInsets.symmetric(horizontal: 3.w),
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: gray8, width: 1),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 20,
                                  child: Image.network(APICalls.baseMediaURL +
                                      widget.product.reviews[index]
                                          .profilePicture),
                                ),
                                SizedBox(
                                  width: 2.w,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.product.reviews[index].name,
                                      style: normalTextMedium,
                                    ),
                                    Text(
                                      DateFormat.yMMMd().format(widget
                                          .product.reviews[index].createdAt),
                                      style: extraSmallTextMedium.copyWith(
                                          fontSize: 12, color: gray4),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                RatingBar(
                                  initialRating: double.parse(
                                      widget.product.reviews[index].starRating),
                                  direction: Axis.horizontal,
                                  allowHalfRating: true,
                                  itemCount: 5,
                                  itemSize: 20,
                                  ratingWidget: RatingWidget(
                                    full: const Icon(
                                      Icons.star,
                                      color: pending1,
                                    ),
                                    half: const Icon(Icons.star_half,
                                        color: pending1),
                                    empty: const Icon(Icons.star_border,
                                        color: pending1),
                                  ),
                                  itemPadding: EdgeInsets.zero,
                                  onRatingUpdate: (rating) {},
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 1.h,
                            ),
                            Text(
                              widget.product.reviews[index].reviewText,
                              style: extraSmallTextRegular,
                              textAlign: TextAlign.left,
                            ),
                          ],
                        ),
                      );
                    }),
              ],
            ),
          ),
          // const Spacer(),
          // Container(
          //   // height: 8.h,
          //   width: 100.w,
          //   decoration: const BoxDecoration(color: white, boxShadow: [
          //     BoxShadow(color: gray8, offset: Offset(0, -8), blurRadius: 72)
          //   ]),
          //   child: Row(
          //     crossAxisAlignment: CrossAxisAlignment.center,
          //     mainAxisSize: MainAxisSize.max,
          //     children: [
          //       const SizedBox(
          //         width: 20,
          //       ),
          //       // Expanded(
          //       //   child: ElevatedButton(
          //       //     onPressed: () {},
          //       //     style: ElevatedButton.styleFrom(
          //       //       backgroundColor: primary7,
          //       //       shape: const StadiumBorder(),
          //       //       padding: const EdgeInsets.symmetric(vertical: 10),
          //       //       elevation: 0,
          //       //     ),
          //       //     child: Text('Add to Cart',
          //       //         style: normalTextBold.copyWith(color: primary1)),
          //       //   ),
          //       // ),
          //       // const SizedBox(
          //       //   width: 20,
          //       // ),
          //       Expanded(
          //         child: ElevatedButton(
          //             onPressed: () {
          //               Navigator.push(
          //                   context,
          //                   MaterialPageRoute(
          //                       builder: (context) =>
          //                           const OrderDetailsScreen()));
          //             },
          //             style: ElevatedButton.styleFrom(
          //               backgroundColor: primary1,
          //               shape: const StadiumBorder(),
          //               padding: const EdgeInsets.symmetric(vertical: 10),
          //               textStyle: normalTextBold.copyWith(color: white),
          //               elevation: 0,
          //             ),
          //             child: const Text('Buy Now')),
          //       ),
          //       const SizedBox(
          //         width: 20,
          //       ),
          //     ],
          //   ),
          // ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton.extended(
            backgroundColor: primary7,
            elevation: 0,
            onPressed: () async {
              // Constants.show();
              await addToCart().then((added) {
                if (added) {
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Product added to cart.'),
                      backgroundColor: success1,
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                          'Something went Wrong. Product could not be added to cart.'),
                      backgroundColor: cancel1,
                    ),
                  );
                }
              });
            },
            label: Text('Add to Cart',
                style: normalTextBold.copyWith(color: primary1)),
          ),
          FloatingActionButton.extended(
            backgroundColor: primary1,
            elevation: 0,
            onPressed: () async {
              await addToCart().then((added) {
                if (added) {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              CartDetailsScreen(cart: updatedCart)));
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                          'Something went Wrong. Product could not be added to cart.'),
                      backgroundColor: cancel1,
                    ),
                  );
                }
              });
            },
            label:
                Text('Buy Now', style: normalTextBold.copyWith(color: white)),
          ),
        ],
      ),
    );
  }

  Future<bool> addToCart() async {
    CartModel cart = await getCart();

    Map<String, dynamic> updateCartBody = {
      'userid': Constants.userIDVal,
      'products': List.generate(cart.data.products.length, (index) {
        return {
          'id': cart.data.products[index].id,
          'qty': cart.data.products[index].qty,
          'updatedAt': cart.data.products[index].updatedAt.toString()
        };
      })
    };
    bool isProductPresent = false;

    for (int i = 0; i < updateCartBody['products'].length; i++) {
      if (updateCartBody['products'][i]['id'] == widget.product.id) {
        isProductPresent = true;
        updateCartBody['products'][i]['qty'] =
            (int.tryParse(updateCartBody['products'][i]['qty'])! + 1)
                .toString();
        updateCartBody['products'][i]['updatedAt'] = DateTime.now().toString();
        break;
      }
    }

    if (!isProductPresent) {
      updateCartBody['products'].add({
        'id': widget.product.id,
        'qty': '1',
        'updatedAt': DateTime.now().toString(),
      });
    }

    APICalls apiCalls = APICalls(
      path: cartURL,
      body: updateCartBody,
    );
    try {
      Map<String, dynamic>? response = await apiCalls.postData();
      print('add cart response : $response');
      updatedCart = CartModel.fromJSON(json: response!);
      Constants.itemsInCart = updatedCart.data.products.length;
      return updatedCart.status == 'Success';
    } catch (e) {
      print('Exception while calling ADD TO CART API: $e');
      return false;
    }
  }
}

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/home/store/product_details.dart';

import '../../api/api_calls.dart';
import '../../api/api_urls.dart';
import '../../constants/constants.dart';
import '../../constants/utils.dart';
import '../../models/store/banner_model.dart';
import '../../models/store/product_model.dart';
import '../../styles/styles.dart';
import '../notifications/notifications.dart';
import '../orders/display_order_details.dart';
import '../profile/profile.dart';
import 'order_details/cart_details.dart';
import 'package:badges/badges.dart' as badges;

class StoreScreen extends StatefulWidget {
  const StoreScreen({Key? key}) : super(key: key);

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  TextEditingController searchFor = TextEditingController();
  bool dataFetched = false, bannerFetched = false;
  late ProductRequests prodRequests;
  late BannerRequests bannerRequests;

  @override
  initState() {
    super.initState();

    fetchBanner();
    fetchProducts();
  }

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
        backgroundColor: white,
        title: Text('STORE', style: heading5.copyWith(color: primary1)),
        automaticallyImplyLeading: false,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const NotificationsScreen()));
            },
            icon: const Icon(
              Icons.notifications_none,
              color: black,
              size: 20,
            ),
          ),
          if (Constants.itemsInCart > 0)
            badges.Badge(
              showBadge: Constants.itemsInCart > 0,
              position: badges.BadgePosition.topEnd(top: 0, end: 0),
              badgeContent: Text(
                Constants.itemsInCart.toString(),
                style: const TextStyle(color: white),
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
          IconButton(
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ProfileScreen()));
            },
            icon: const Icon(
              Icons.person,
              color: black,
              size: 20,
            ),
          ),
        ],
      ),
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
          //       SizedBox(
          //         width: 2.w,
          //       ),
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
          //         onPressed: () {},
          //         style: ElevatedButton.styleFrom(
          //           shape: const CircleBorder(),
          //           backgroundColor: primary1,
          //         ),
          //         child: const Icon(
          //           Icons.filter_alt_outlined,
          //           color: white,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          if (bannerFetched && bannerRequests.data.length > 0)
            CarouselSlider(
              options: CarouselOptions(
                  viewportFraction: 1, autoPlay: true, height: 20.h),
              items: bannerRequests.data
                  .map((item) => Container(
                        margin: const EdgeInsets.only(left: 20, right: 20),
                        decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(
                                  Constants.baseMediaURL + item.imageUrl),
                              fit: BoxFit.fitWidth,
                            ),
                            borderRadius: const BorderRadius.all(
                              Radius.circular(16),
                            )),
                      ))
                  .toList(),
            ),
          if (dataFetched)
            Flexible(
              child: GridView.builder(
                  controller: ScrollController(),
                  padding: EdgeInsets.all(5.w),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 20,
                      crossAxisSpacing: 20,
                      childAspectRatio: 5 / 7),
                  shrinkWrap: true,
                  itemCount: prodRequests.data.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AspectRatio(
                          aspectRatio: 1,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          ProductDetailsScreen(
                                              prodRequests.data[index])));
                            },
                            child: Container(
                              // padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                  color: background,
                                  border: Border.all(color: gray9, width: 1),
                                  borderRadius: BorderRadius.circular(10),
                                  image: prodRequests
                                          .data[index].images.isNotEmpty
                                      ? DecorationImage(
                                          image: NetworkImage(
                                              Constants.baseMediaURL +
                                                  prodRequests
                                                      .data[index].images[0]
                                              // "https://cdn.pixabay.com/photo/2015/04/23/22/00/tree-736885__480.jpg"
                                              ),
                                          fit: BoxFit.cover)
                                      : const DecorationImage(
                                          image: AssetImage(
                                              'assets/images/logo.png'),
                                          fit: BoxFit.cover)),
                            ),
                          ),
                        ),
                        Text(
                          prodRequests.data[index].name,
                          style: normalTextMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (double.parse(prodRequests.data[index].price) >
                            double.parse(
                                prodRequests.data[index].discountedPrice))
                          Row(
                            children: [
                              Text('₹ ${prodRequests.data[index].price}',
                                  style: smallTextBold.copyWith(
                                      decoration: TextDecoration.lineThrough,
                                      color: const Color(0xff747577))),
                              const SizedBox(
                                width: 8,
                              ),
                              Text(
                                  '₹ ${prodRequests.data[index].discountedPrice}',
                                  style: smallTextBold),
                            ],
                          )
                        else
                          Text('₹ ${prodRequests.data[index].discountedPrice}',
                              style: smallTextBold),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: pending1,
                            ),
                            Text(
                              getAverageReview(prodRequests.data[index]),
                              style: smallTextMedium,
                            )
                          ],
                        ),
                      ],
                    );
                  }),
            )
          else
            const Center(
              child: CircularProgressIndicator(),
            )
        ],
      ),
    );
  }

  Future<void> fetchProducts() async {
    APICalls apiCalls = APICalls(path: producesURL, body: {});

    try {
      var response = await apiCalls.getData();
      // print('token ${MyApp.token}');
      // print('getBloodRequestsResponse:  $response');
      if (response != null) {
        print(response);
        prodRequests = ProductRequests.fromJSON(json: response);
        // print('blood requests ${bloodRequests.data.length}');
        // print(bloodRequests.status);
        // print(bloodRequests.data);
      }
    } catch (e) {
      print('Exception while calling GET PRODUCTS API: $e');
    }
    if (mounted) {
      setState(() {
        dataFetched = true;
      });
    }
  }

  Future<void> fetchBanner() async {
    APICalls apiCalls = APICalls(path: bannerURL, body: {});

    try {
      var response = await apiCalls.getData();
      // print('token ${MyApp.token}');
      // print('getBloodRequestsResponse:  $response');
      if (response != null) {
        print(response);
        bannerRequests = BannerRequests.fromJSON(json: response);
        // print('blood requests ${bloodRequests.data.length}');
        // print(bloodRequests.status);
        // print(bloodRequests.data);
      }
    } catch (e) {
      print('Exception while calling GET BANNERS API: $e');
    }
    if (mounted) {
      setState(() {
        bannerFetched = true;
      });
    }
  }
}

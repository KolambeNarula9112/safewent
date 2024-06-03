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

import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class StoreScreen extends StatefulWidget {
  const StoreScreen({Key? key}) : super(key: key);

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  TextEditingController searchFor = TextEditingController();
  bool dataFetched = false, bannerFetched = false;
  ProductRequests? prodRequests;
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
        backgroundColor: Colors.white,
        title: const Text('STORE',
            style: TextStyle(color: Colors.black, fontSize: 20)),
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
            icon: const Icon(Icons.notifications_none,
                color: Colors.black, size: 20),
          ),
          if (Constants.itemsInCart > 0)
            badges.Badge(
              showBadge: Constants.itemsInCart > 0,
              position: badges.BadgePosition.topEnd(top: 0, end: 0),
              badgeContent: Text(
                Constants.itemsInCart.toString(),
                style: const TextStyle(color: Colors.white),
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
                icon: const Icon(Icons.shopping_cart,
                    color: Colors.black, size: 20),
              ),
            ),
          IconButton(
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ProfileScreen()));
            },
            icon: const Icon(Icons.person, color: Colors.black, size: 20),
          ),
        ],
      ),
      body: Column(
        children: [
          if (bannerFetched && bannerRequests.data.length > 0)
            CarouselSlider(
              options: CarouselOptions(
                  viewportFraction: 1, autoPlay: true, height: 20.h),
              items: bannerRequests.data.map((item) {
                String imageUrl = Constants.baseMediaURL + item.imageUrl;
                print('Banner image URL: $imageUrl'); // Logging the URL
                return Container(
                  margin: const EdgeInsets.only(left: 20, right: 20),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(imageUrl),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(16)),
                  ),
                );
              }).toList(),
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
                  childAspectRatio: 5 / 7,
                ),
                itemCount: prodRequests?.data.length,
                itemBuilder: (BuildContext context, int index) {
                  if (prodRequests == null ||
                      prodRequests!.data == null ||
                      index >= prodRequests!.data!.length) {
                    // Return an empty container or placeholder if prodRequests is null or data is null
                    return Container(
                      color: Colors.green,
                    );
                  }
                  String imageUrl = Constants.baseMediaURL +
                      (prodRequests!.data[index].images.isNotEmpty
                          ? prodRequests!.data[index].images[0]
                          : '');
                  print('Product image URL: $imageUrl'); // Logging the URL
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (prodRequests!.data[index].images.isNotEmpty)
                        AspectRatio(
                          aspectRatio: 1,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ProductDetailsScreen(
                                        prodRequests!.data[index])),
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                border: Border.all(
                                    color: Colors.grey[400]!, width: 1),
                                borderRadius: BorderRadius.circular(10),
                                image: (prodRequests?.data[index].images ?? [])
                                        .isNotEmpty
                                    ? DecorationImage(
                                        image: NetworkImage(imageUrl),
                                        fit: BoxFit.cover,
                                      )
                                    : const DecorationImage(
                                        image: AssetImage(
                                            'assets/images/logo.png'),
                                        fit: BoxFit.cover,
                                      ),
                              ),
                            ),
                          ),
                        ),
                      Text(
                        prodRequests?.data[index].name ?? '',
                        style: TextStyle(fontSize: 16),
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (double.parse(prodRequests!.data[index].price) >
                          double.parse(
                              prodRequests?.data[index].discountedPrice ?? ''))
                        Row(
                          children: [
                            Text(
                              '₹ ${prodRequests?.data[index].price}',
                              style: const TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                  color: Colors.grey),
                            ),
                            const SizedBox(width: 8),
                            Text(
                                '₹ ${prodRequests?.data[index].discountedPrice}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                          ],
                        )
                      else
                        Text('₹ ${prodRequests?.data[index].discountedPrice}',
                            style:
                                const TextStyle(fontWeight: FontWeight.bold)),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.orange),
                          Text(
                            getAverageReview(prodRequests!.data[index]),
                            style: TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            )
          else
            const Center(
              child: CircularProgressIndicator(),
            ),
        ],
      ),
    );
  }

  Future<void> fetchProducts() async {
    APICalls apiCalls = APICalls(path: producesURL, body: {});

    try {
      var response = await apiCalls.getData().then((value) {
        if (value != null) {
          print('Products response: $value'); // Logging the response
          prodRequests = ProductRequests.fromJSON(json: value);
          print(
              'Parsed product requests: $prodRequests'); // Logging parsed product requests
        }
      });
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
      if (response != null) {
        print('Banner response: $response'); // Logging the response
        bannerRequests = BannerRequests.fromJSON(json: response);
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

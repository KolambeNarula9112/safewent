import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/home/store/product_details.dart';

import '../../styles/styles.dart';
import '../profile/profile.dart';

class StoreScreen extends StatefulWidget {
  const StoreScreen({Key? key}) : super(key: key);

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  TextEditingController searchFor = TextEditingController();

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
            onPressed: () {},
            icon: const Icon(Icons.wallet, color: black, size: 20),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none,
              color: black,
              size: 20,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.shopping_cart, color: black, size: 20),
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
                SizedBox(
                  width: 2.w,
                ),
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
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    backgroundColor: primary1,
                  ),
                  child: const Icon(
                    Icons.filter_alt_outlined,
                    color: white,
                  ),
                ),
              ],
            ),
          ),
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
                itemCount: 15,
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
                                        const ProductDetailsScreen()));
                          },
                          child: Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: background,
                                border: Border.all(color: gray9, width: 1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const ColoredBox(
                                color: Color(0xFF123456),
                              )),
                        ),
                      ),
                      const Text(
                        'Gray Motorcycle Helmet',
                        style: normalTextMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Text('\$ 100.00', style: smallTextBold),
                      Row(
                        children: const [
                          Icon(
                            Icons.star,
                            color: pending1,
                          ),
                          Text(
                            '4.5',
                            style: smallTextMedium,
                          )
                        ],
                      ),
                    ],
                  );
                }),
          ),
        ],
      ),
    );
  }
}

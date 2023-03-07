import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/home/vehicle/vehicle_details.dart';

import '../../styles/styles.dart';
import '../profile/profile.dart';
import 'add_vehicle.dart';

class VehicleScreen extends StatefulWidget {
  const VehicleScreen({Key? key}) : super(key: key);

  @override
  State<VehicleScreen> createState() => _VehicleScreenState();
}

class _VehicleScreenState extends State<VehicleScreen> {
  int n = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: white,
          title: Text('VEHICLES', style: heading5.copyWith(color: primary1)),
          automaticallyImplyLeading: false,
          elevation: 0,
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  n++;
                });
              },
              icon: const Icon(
                Icons.notifications_none,
                color: black,
                size: 20,
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  n = 0;
                });
              },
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
        body: n == 0
            ? Center(
                child: SvgPicture.asset(
                  'assets/svg/noVehicles.svg',
                  height: 30.h,
                ),
              )
            : ListView.builder(
                itemCount: n,
                shrinkWrap: true,
                padding: EdgeInsets.only(left: 5.w, right: 5.w, bottom: 10.h),
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.symmetric(vertical: 2.h),
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(color: gray8)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 60,
                          width: 60,
                          margin: EdgeInsets.only(right: 5.w),
                          decoration: BoxDecoration(
                            color: gray9,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.people,
                            color: gray4,
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Grand i10',
                              style: normalTextSemiBold,
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 10),
                              decoration: BoxDecoration(
                                color: primary10,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Text('GJ05 AB 1234',
                                  style: smallTextMedium.copyWith(
                                      color: primary2)),
                            ),
                          ],
                        ),
                        const Spacer(),
                        PopupMenuButton<int>(
                          onSelected: (int i) {
                            if (i == 0) {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          VehicleDetailsScreen()));
                            }
                          },
                          itemBuilder: (BuildContext context) =>
                              <PopupMenuEntry<int>>[
                            const PopupMenuItem(
                              value: 0,
                              child: Text('View'),
                            ),
                            const PopupMenuItem(
                              value: 1,
                              child: Text('Link QR Code'),
                            ),
                            const PopupMenuItem(
                              value: 2,
                              child: Text('Link Tracker'),
                            ),
                            const PopupMenuItem(
                              value: 0,
                              child: Text('Delete'),
                            ),
                          ],
                        ),
                        // IconButton(
                        //   onPressed: (){
                        //   },
                        //   icon: const Icon(Icons.more_vert, color: black,),
                        // ),
                      ],
                    ),
                  );

/*
              return ListTile(
                style: ListTileStyle.list,
                leading: Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: gray9,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.people, color: gray4,),
                ),
                title: const Text('Grand i10', style: normalTextSemiBold,),
                subtitle: Container(
                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  decoration: BoxDecoration(
                    color: primary10,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text('GJ05 AB 1234', style: smallTextMedium.copyWith(color: primary2)),
                ),
                trailing: IconButton(
                  onPressed: (){
                  },
                  icon: const Icon(Icons.more_vert, color: black,),
                ),
              );
              */
                }),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const AddVehicleScreen()));
          },
          backgroundColor: primary1,
          elevation: 0,
          label: Text(
            'Add New',
            style: normalTextBold.copyWith(color: white),
          ),
          icon: const Icon(
            Icons.add,
            color: white,
          ),
        ),
      ),
    );
  }
}

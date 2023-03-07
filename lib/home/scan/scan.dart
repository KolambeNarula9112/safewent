import 'package:flutter/material.dart';
import 'package:softwent/home/faqs/faqs.dart';
import 'package:softwent/home/notifications/notifications.dart';
import 'package:softwent/home/profile/profile.dart';
import 'package:softwent/home/scan/scan_details.dart';

import '../../styles/styles.dart';
import '../faqs/sos_details.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({Key? key}) : super(key: key);

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ElevatedButton(
          //   onPressed: (){
          //     Navigator.push(context, MaterialPageRoute(builder: (context) => ScanDetailsScreen()));
          //   },
          //   style: ElevatedButton.styleFrom(backgroundColor: primary1),
          //   child: const Text('Scan Details'),
          // ),
          // ElevatedButton(
          //   onPressed: (){
          //     Navigator.push(context, MaterialPageRoute(builder: (context) => const NotificationsScreen()));
          //   },
          //   style: ElevatedButton.styleFrom(backgroundColor: primary1),
          //   child: const Text('Notification'),
          // ),
          // ElevatedButton(
          //   onPressed: (){
          //     Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
          //   },
          //   style: ElevatedButton.styleFrom(backgroundColor: primary1),
          //   child: const Text('My Profile'),
          // ),
          // ElevatedButton(
          //   onPressed: (){
          //     Navigator.push(context, MaterialPageRoute(builder: (context) => SOSDetailsScreen()));
          //   },
          //   style: ElevatedButton.styleFrom(backgroundColor: primary1),
          //   child: const Text('SOS Details'),
          // ),
          // ElevatedButton(
          //   onPressed: (){
          //     Navigator.push(context, MaterialPageRoute(builder: (context) => FAQScreen()));
          //   },
          //   style: ElevatedButton.styleFrom(backgroundColor: primary1),
          //   child: const Text('FAQs'),
          // ),
        ],
      ),
    );
  }
}

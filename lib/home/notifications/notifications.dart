import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/models/notification/sos_call_model.dart';
import 'package:softwent/styles/styles.dart';

import '../../api/api_calls.dart';
import '../../api/api_urls.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool dataFetched = false;
  List<SosCalls> allSosCalls = [];

  fetchMySosCalls() async {
    APICalls apiCalls = APICalls(path: getMySOSCallURL, body: {});

    try {
      var response = await apiCalls.getData();
      print(response);
      if (response != null) {
        for (int i = 0; i < response['data'].length; i++) {
          allSosCalls.add(SosCalls.fromJSON(json: response['data'][i]));
        }
        allSosCalls = allSosCalls.reversed.toList();
      }
    } catch (e) {
      print('Exception while calling GET USER VEHICLE API: $e');
    }
    if (mounted) {
      setState(() {
        dataFetched = true;
      });
    }
  }

  @override
  initState() {
    fetchMySosCalls();
    super.initState();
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
          'SOS Calls',
          style: heading5,
        ),
      ),
      backgroundColor: white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(5.w),
          child: Column(
            children: [
              if (dataFetched && allSosCalls.isNotEmpty)
                for (int i = 0; i < allSosCalls.length; i++)
                  Container(
                    width: 90.w,
                    padding: EdgeInsets.symmetric(vertical: 1.h),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: gray9, width: 1),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 10.w,
                          width: 10.w,
                          margin: EdgeInsets.only(right: 2.w),
                          decoration: BoxDecoration(
                            color: gray9,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.call,
                            color: gray4,
                          ),
                        ),
                        SizedBox(
                          width: 75.w,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                allSosCalls[i].reasonText,
                                style: normalTextSemiBold,
                              ),
                              Text(
                                allSosCalls[i].notificationText,
                                style: smallTextMedium.copyWith(color: gray3),
                              ),
                              Align(
                                alignment: Alignment.bottomRight,
                                child: Text(
                                    DateFormat.yMd().add_jm().format(
                                        allSosCalls[i].createdAt.toLocal()),
                                    style: extraSmallTextMedium.copyWith(
                                        color: gray3)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

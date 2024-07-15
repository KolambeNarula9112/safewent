import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:softwent/api/api_calls.dart';
import 'package:softwent/api/api_urls.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../constants/constants.dart';
import '../../models/sos/scan_result_sos_model.dart';
import '../../styles/styles.dart';
import '../profile/changenotifier.dart';

class ScanDetailsScreen extends StatefulWidget {
  ScanDetailsScreen({Key? key, required this.qrcodeID}) : super(key: key);

  final String qrcodeID;

  @override
  State<ScanDetailsScreen> createState() => _ScanDetailsScreenState();
}

class _ScanDetailsScreenState extends State<ScanDetailsScreen> {
  String scannedReasonId = '';
  ScanResultSOSModel? scanResult;
  ReasonsModel? reasons;

  bool reasonsFetched = false, dataFetched = false;

  @override
  initState() {
    super.initState();
    getScanResultDetails();
    getReasons();
    setShowContactsValue();
  }

  void setShowContactsValue() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool showContacts = prefs.getBool("ShowContacts") ?? false;
    Provider.of<ContactVisibilityProvider>(context, listen: false)
        .toggleShowContacts(showContacts);
  }

  @override
  Widget build(BuildContext context) {
    bool showContacts =
        Provider.of<ContactVisibilityProvider>(context).showContacts;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.keyboard_arrow_left,
            color: black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (dataFetched && scanResult != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.h),
                    decoration: BoxDecoration(
                      color: gray10,
                      border: Border.all(color: gray3, width: 1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      scanResult!.vehical.registrationNumber,
                      style: heading4,
                    ),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  if (showContacts)
                    const Text(
                      'This Vehicle belongs to',
                      style: heading3,
                    ),
                  SizedBox(
                    height: 2.h,
                  ),
                  if (showContacts)
                    ListTile(
                      tileColor: white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      leading: CircleAvatar(
                        radius: 8.w,
                        backgroundColor: cancel3,
                      ),
                      title: Text(
                        scanResult!.user.name,
                        style: smallTextSemiBold,
                      ),
                      subtitle: Text(
                        '${'***'.padLeft(scanResult!.user.phone.length - 4, '*')}${scanResult!.user.phone.substring(scanResult!.user.phone.length - 4)}',
                        style: extraSmallTextSemiBold.copyWith(color: gray3),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(
                            radius: 15,
                            backgroundColor: primary1,
                            child: IconButton(
                              onPressed: () {
                                launchUrl(Uri(
                                    scheme: 'tel',
                                    path: scanResult!.user.phone));
                              },
                              icon: const Icon(
                                Icons.phone,
                                color: white,
                                size: 15,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 2.w,
                          ),
                          CircleAvatar(
                            radius: 15,
                            backgroundColor: primary1,
                            child: IconButton(
                              onPressed: () {
                                launchUrl(Uri(
                                    scheme: 'sms',
                                    path: scanResult!.user.phone));
                              },
                              icon: const Icon(
                                Icons.message,
                                color: white,
                                size: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              )
            else
              const Center(
                child: CircularProgressIndicator(),
              ),
            SizedBox(
              height: 3.h,
            ),
            Text(
              'Mark Vehicle',
              style: smallTextMedium.copyWith(color: gray3),
            ),
            if (reasonsFetched && reasons != null && reasons!.data.isNotEmpty)
              Container(
                width: 90.w,
                height: 7.h,
                margin: EdgeInsets.symmetric(vertical: 1.h),
                padding: EdgeInsets.all(1.h),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: scannedReasonId.isNotEmpty ? scannedReasonId : null,
                    style: smallTextRegular.copyWith(color: gray3),
                    items: reasons!.data
                        .map<DropdownMenuItem<String>>((Reason value) {
                      print(
                          "ReasonText: ${value.reasonText}"); // Print each reasonText
                      return DropdownMenuItem<String>(
                        value: value.id,
                        child: Text(value.reasonText),
                      );
                    }).toList(),
                    onChanged: (String? value) {
                      print("Dropdown selected value: $value");
                      if (value != null) {
                        setState(() {
                          scannedReasonId = value;
                          print("Updated Scanned ReasonId: $scannedReasonId");
                        });
                      }
                    },
                  ),
                ),
              )
            else
              const Center(
                child: CircularProgressIndicator(),
              ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: cancel1,
        elevation: 0,
        onPressed: () async {
          await makeSOSCall().then((value) {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(value 
                  ? 'SOS Call made successfully.'
                  : 'Something Went Wrong'),
              backgroundColor: value ? success1 : cancel1,
            ));
          });
        },
        label: Text(
          'SOS Call',
          style: normalTextBold.copyWith(color: white),
        ),
        extendedPadding: EdgeInsets.symmetric(horizontal: 30.w),
      ),
    );
  }

  Future<void> getReasons() async {
    try {
      APICalls apiCalls = APICalls(path: reasonsURL, body: {});
      final response = await apiCalls.getData();
      print('API Response: $response'); // Log the entire response
      if (response != null) {
        print('Reasons data fetched successfully');
        final reasonsModel = ReasonsModel.fromJSON(json: response['body']);
        setState(() {
          reasons = reasonsModel;
          scannedReasonId = reasonsModel.data[0].id;
          reasonsFetched = true;
        });
        if (reasonsModel.status && reasonsModel.data.isNotEmpty) {
          setState(() {
            reasons = reasonsModel;
            scannedReasonId = reasonsModel.data[0].id;
            reasonsFetched = true;
          });
          print("Initial Scanned ReasonId: $scannedReasonId");
        } else {
          print('No reasons found: ${reasonsModel.message}');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('No reasons found: ${reasonsModel.message}'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        print('Error fetching reasons data: Response is null');
      }
    } catch (e) {
      print('Error fetching reasons data: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error fetching reasons data.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> getScanResultDetails() async {
    debugPrint('!@# ${widget.qrcodeID}');
    APICalls apiCalls =
        APICalls(path: '$qrcodeSOSCallURL/${widget.qrcodeID}', body: {});
    await apiCalls.getData().then((response) {
      if (response != null) {
        log('SCAN RESULTS:');
        log(response.toString());
        scanResult = ScanResultSOSModel.fromJSON(json: response);
        setState(() {
          dataFetched = true;
        });
      }
    });
  }

//   Future<bool> makeSOSCall() async {
//     bool sosCallMade = false;
//     print("Scanned ReasonId for SOS Call: $scannedReasonId");
//     APICalls apiCalls = APICalls(path: qrcodeSOSCallURL, body: {
//       "creatorNumber": Constants.phoneVal,
//       "creatorName": Constants.nameVal,
//       "reasonId": scannedReasonId,
//       "vehicleNumber": scanResult!.vehical.registrationNumber,
//       "user": scanResult!.user.id
//     });
//     await apiCalls.postData().then((response) {
//       print("Response : $response");
//       if (response != null && response.containsKey('status')) {
//         sosCallMade = response['status'] == 'Success';
//       }
//     });
//     return sosCallMade;
//   }
// }
Future<bool> makeSOSCall() async {
  bool sosCallMade = false;
  print("Scanned ReasonId for SOS Call: $scannedReasonId");

  // Send the notification to the device
  await _sendSOSCallNotification();

  // Make the SOS call
  APICalls apiCalls = APICalls(path: qrcodeSOSCallURL, body: {
    "creatorNumber": Constants.phoneVal,
    "creatorName": Constants.nameVal,
    "reasonId": scannedReasonId,
    "vehicleNumber": scanResult!.vehical.registrationNumber,
    "user": scanResult!.user.id
  });
  await apiCalls.postData().then((response) {
    print("Response : $response");
    if (response != null && response.containsKey('status')) {
      sosCallMade = response['status'] == 'Success';
    }
  });
  return sosCallMade;
}

Future<void> _sendSOSCallNotification() async {
  try {
    if (Constants.fcmToken != null) {
      await FirebaseMessaging.instance.sendMessage(
        to: Constants.fcmToken!, // Use the non-nullable version with !
        data: {
          'type': 'sos_call',
          // Add any additional data you want to include in the notification
        },
      );
    } else {
      print('FCM token is null, unable to send SOS call notification');
    }
  } catch (e) {
    print('Error sending SOS call notification: $e');
  }
}
}
class ReasonsModel {
  final bool status;
  final String message;
  final List<Reason> data;

  const ReasonsModel(
      {required this.status, required this.message, required this.data});

  factory ReasonsModel.fromJSON({required Map<String, dynamic> json}) {
    print('ReasonsModel.fromJSON() called');
    print('JSON data for reason: $json');

    List<Reason> data = <Reason>[];
    bool status = false;
    String? message;

    if (json.containsKey('success') && json['success'] is bool) {
      status = json['success'];
    }

    if (json.containsKey('message') && json['message'] is String) {
      message = json['message'];
    }

    if (json.containsKey('data') && json['data'] is List) {
      print('data key found in JSON, and it is a list');
      for (var reasonJson in json['data']) {
        if (reasonJson is Map<String, dynamic>) {
          print('Creating Reason from JSON: $reasonJson');
          data.add(Reason.fromJSON(json: reasonJson));
        } else {
          print('Reason JSON is not a map: $reasonJson');
        }
      }
    } else {
      print('data key not found in JSON or data is not a list');
    }

    return ReasonsModel(
      status: status,
      message: message ?? 'NULL',
      data: data,
    );
  }
}

class Reason {
  final String id;
  final String reasonText;
  final String notificationText;

  const Reason(
      {required this.id,
      required this.reasonText,
      required this.notificationText});

  factory Reason.fromJSON({required Map<String, dynamic> json}) {
    return Reason(
      id: json.containsKey('_id') ? json['_id'] ?? 'NULL' : 'NULL',
      reasonText: json.containsKey('reasonText')
          ? json['reasonText'] ?? 'NULL'
          : 'NULL',
      notificationText: json.containsKey('notificationText')
          ? json['notificationText'] ?? 'NULL'
          : 'NULL',
    );
  }
}

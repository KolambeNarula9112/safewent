import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/api/api_calls.dart';
import 'package:softwent/api/api_urls.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../constants/constants.dart';
import '../../models/sos/scan_result_sos_model.dart';
import '../../styles/styles.dart';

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
    getScanResultDetails();
    getReasons();
  }

  @override
  Widget build(BuildContext context) {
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
                      scanResult!.vehicle.registrationNumber,
                      style: heading4,
                    ),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  const Text(
                    'This Vehicle belongs to',
                    style: heading3,
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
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
                      scanResult!.user.phone,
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
                                  scheme: 'tel', path: scanResult!.user.phone));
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
                                  scheme: 'sms', path: scanResult!.user.phone));
                            },
                            icon: const Icon(
                              Icons.message,
                              color: white,
                              size: 15,
                            ),
                          ),
                        ),
                        /*ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primary1,
                                  shape: const CircleBorder(),
                                ),
                                onPressed: (){},
                                child: const Icon(Icons.phone, color: white,),
                              ),
                              MaterialButton(
                                shape: const CircleBorder(),
                                color: primary1,
                                onPressed: (){},
                                child: const Icon(Icons.telegram, color: white,),
                              ),*/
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
            if (reasonsFetched && reasons!.data.isNotEmpty)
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
                  child: DropdownButton(
                    value: scannedReasonId,
                    style: smallTextRegular.copyWith(color: gray3),
                    items: reasons!.data
                        .map<DropdownMenuItem<String>>((Reason value) {
                      return DropdownMenuItem<String>(
                        value: value.id,
                        child: Text(value.reasonText),
                      );
                    }).toList(),
                    onChanged: (value) {
                      print("value:$value");
                      if (value != null) {
                        setState(() {
                          scannedReasonId = value;
                        });
                      }
                      print("Scanned ReasonId: $scannedReasonId");
                    },
                  ),
                ),
              )
            else
              const Center(
                child: CircularProgressIndicator(),
              )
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
    APICalls apiCalls = APICalls(path: reasonsURL, body: {});
    await apiCalls.getData().then((response) {
      if (response != null) {
        reasons = ReasonsModel.fromJSON(json: response);
        if (reasons != null && reasons!.data.isNotEmpty) {
          scannedReasonId = reasons!.data[0].id;
           print("Initial Scanned ReasonId: $scannedReasonId");
          setState(() {
            reasonsFetched = true;
          });
        } else {
          // Show snackbar if no data is found
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('No reasons found.'),
            backgroundColor: Colors.green,
          ));
        }
      }
    });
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

  Future<bool> makeSOSCall() async {
    bool sosCallMade = false;
    print("Scanned ReasonId for SOS Call: $scannedReasonId");
    APICalls apiCalls = APICalls(path: qrcodeSOSCallURL, body: {
      "creatorNumber": Constants.phoneVal,
      "creatorName": Constants.nameVal,
      "reasonId": scannedReasonId,
      "vehicleNumber": scanResult!.vehicle.registrationNumber,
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
}

class ReasonsModel {
  final bool status;
  final String message;
  final List<Reason> data;

  const ReasonsModel(
      {required this.status, required this.message, required this.data});

  factory ReasonsModel.fromJSON({required Map<String, dynamic> json}) {
    List<Reason> data = <Reason>[];
    if (json.containsKey('data') &&
        json['data'] != null &&
        json['data'].length > 0) {
      for (var reason in json['data']) {
        data.add(Reason.fromJSON(json: reason));
      }
    }
    return ReasonsModel(
        status: json.containsKey('status') ? json['status'] ?? false : false,
        message:
            json.containsKey('message') ? json['message'] ?? 'NULL' : 'NULL',
        data: data);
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

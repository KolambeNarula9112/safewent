import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/api/api_calls.dart';
import 'package:softwent/home/vehicle/add_vehicle_document.dart';
import 'package:softwent/models/vehicles/user_vehicle.dart';
import 'package:softwent/models/vehicles/vehicle_doc_model.dart';

import '../../api/api_urls.dart';
import '../../constants/constants.dart';
import '../../models/vehicles/vehicle_brand_model.dart';
import '../../models/vehicles/vehicle_model_model.dart';
import '../../models/vehicles/vehicle_type_model.dart';
import '../../styles/styles.dart';

class VehicleDetailsScreen extends StatefulWidget {
  UserVehicle userVehicle;
  VehicleTypeRequest vehicleTypeRequest;
  VehicleBrandRequest vehicleBrandRequest;
  VehicleModelRequest vehicleModelRequest;
  VehicleDetailsScreen(this.userVehicle, this.vehicleTypeRequest,
      this.vehicleBrandRequest, this.vehicleModelRequest,
      {Key? key})
      : super(key: key);

  @override
  State<VehicleDetailsScreen> createState() => _VehicleDetailsScreenState();
}

class _VehicleDetailsScreenState extends State<VehicleDetailsScreen> {
  String getVehicleModelName(String _id) {
    for (int i = 0; i < widget.vehicleModelRequest.data.length; i++) {
      if (widget.vehicleModelRequest.data[i].id == _id) {
        return widget.vehicleModelRequest.data[i].name;
      }
    }
    return "";
  }

  String getVehicleBrandName(String _id) {
    for (int i = 0; i < widget.vehicleBrandRequest.data.length; i++) {
      if (widget.vehicleBrandRequest.data[i].id == _id) {
        return widget.vehicleBrandRequest.data[i].name;
      }
    }
    return "";
  }

  @override
  void initState() {
    // TODO: implement initState
    getVehicleDocuments();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: white,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: DefaultTabController(
        length: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.all(5.w),
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.h),
              decoration: BoxDecoration(
                color: gray10,
                border: Border.all(color: gray3, width: 1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                widget.userVehicle.registrationNumber.toUpperCase(),
                style: heading4,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: ListTile(
                leading: const CircleAvatar(
                  radius: 30,
                  backgroundColor: black,
                ),
                title: Text(
                  getVehicleModelName(widget.userVehicle.vehicleModelId),
                  style: smallTextSemiBold,
                ),
                subtitle: Text(
                    getVehicleBrandName(widget.userVehicle.vehicleBrandId),
                    style: extraSmallTextSemiBold.copyWith(color: gray3)),
                tileColor: background,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: const BorderSide(color: gray10, width: 1)),
              ),
            ),
            const TabBar(
              labelStyle: smallTextSemiBold,
              labelColor: gray1,
              unselectedLabelColor: gray4,
              indicatorColor: gray1,
              tabs: [
                Tab(
                  text: 'Documents',
                ),
                Tab(
                  text: 'Location History',
                ),
              ],
            ),
            const Divider(
              height: 1,
              thickness: 2,
            ),
            Flexible(
              child: TabBarView(children: [
                FutureBuilder<VehicleDocumentsModel>(
                  future: getVehicleDocuments(),
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return Center(
                        child: Text(
                            'ERROR WHILE FETCHING VEHICLE DOCUMENTS: ${snapshot.error}'),
                      );
                    } else if (!snapshot.hasData) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (snapshot.hasData) {
                      if (snapshot.data!.status) {
                        if (snapshot.data!.data.isNotEmpty) {
                          return ListView.builder(
                              padding: EdgeInsets.only(
                                  left: 5.w, right: 5.w, bottom: 9.h),
                              itemCount: snapshot.data!.data.length,
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                return Container(
                                  padding: EdgeInsets.symmetric(vertical: 2.h),
                                  decoration: const BoxDecoration(
                                    border: Border(
                                        bottom: BorderSide(color: gray8)),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                          height: 7.h,
                                          width: 20.w,
                                          margin: EdgeInsets.only(right: 5.w),
                                          color: pending3,
                                          // decoration: BoxDecoration(
                                          //   color: gray9,
                                          //   borderRadius: BorderRadius.circular(8),
                                          // ),
                                          child: Image.network(
                                              Constants.baseMediaURL +
                                                  snapshot.data!.data[index]
                                                      .frontImg)),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            snapshot.data!.data[index].name,
                                            style: normalTextSemiBold,
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 10),
                                            decoration: BoxDecoration(
                                              color: primary10,
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                            ),
                                            child: Text(
                                                snapshot.data!.data[index]
                                                    .documentNumber,
                                                style: smallTextMedium.copyWith(
                                                    color: primary2)),
                                          ),
                                        ],
                                      ),
                                      Spacer(),
                                      PopupMenuButton<int>(
                                        itemBuilder: (context) =>
                                            <PopupMenuEntry<int>>[
                                          const PopupMenuItem(
                                            value: 0,
                                            child: Text('View Document'),
                                          ),
                                          const PopupMenuItem(
                                            value: 1,
                                            child: Text('Update Document'),
                                          ),
                                          const PopupMenuItem(
                                            value: 2,
                                            child: Text('Delete Document'),
                                          ),
                                        ],
                                        onSelected: (val) async {
                                          if (val == 0) {
                                            showVehicleDoc(
                                                snapshot.data!.data[index]);
                                          } else if (val == 1) {
                                          } else if (val == 2) {
                                            await deleteDoc(snapshot
                                                    .data!.data[index].id)
                                                .then((deleted) {
                                              if (deleted) {
                                                setState(() {});
                                              }
                                            });
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                );
                              });
                        }
                        return const Center(
                          child:
                              Text('NO DOCUMENTS FOUND FOR SELECTED VEHICLE'),
                        );
                      }
                      return const Center(
                        child: Text(
                            'SOMETHING WENT WRONG...PLEASE TRY AGAIN LATER'),
                      );
                    } else {
                      return const Center(
                        child: Text(
                            'SOMETHING WENT WRONG...PLEASE TRY AGAIN LATER'),
                      );
                    }
                  },
                ),
                Center(
                  child: Text("Coming Soon"),
                )
                // ListView.builder(
                //     padding:
                //         EdgeInsets.only(left: 5.w, right: 5.w, bottom: 9.h),
                //     itemCount: 10,
                //     shrinkWrap: true,
                //     itemBuilder: (context, index) {
                //       return Container(
                //           padding: EdgeInsets.all(5.w),
                //           margin: EdgeInsets.only(top: 2.h),
                //           decoration: BoxDecoration(
                //             border: Border.all(color: gray8),
                //             borderRadius: BorderRadius.circular(15),
                //           ),
                //           child: Column(
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               Row(
                //                 children: [
                //                   ElevatedButton(
                //                       onPressed: () {},
                //                       style: ElevatedButton.styleFrom(
                //                         backgroundColor: primary1,
                //                         shape: const CircleBorder(),
                //                       ),
                //                       child: const Icon(
                //                         Icons.alarm_outlined,
                //                       )),
                //                   Text(
                //                     '9:31 AM 10:38 PM',
                //                     style: normalTextMedium.copyWith(
                //                         color: primary1),
                //                   ),
                //                   const Spacer(),
                //                   Container(
                //                     padding: const EdgeInsets.symmetric(
                //                         vertical: 5, horizontal: 10),
                //                     decoration: BoxDecoration(
                //                       color: primary10,
                //                       borderRadius: BorderRadius.circular(5),
                //                     ),
                //                     child: Text('6H 20M',
                //                         style: smallTextMedium.copyWith(
                //                             color: primary2)),
                //                   ),
                //                 ],
                //               ),
                //               const Divider(
                //                 color: gray8,
                //                 thickness: 1,
                //               ),
                //               const Text(
                //                 '2393 Hamilton Drive',
                //                 style: normalTextMedium,
                //               ),
                //               SizedBox(
                //                 height: 1.h,
                //               ),
                //               const Text(
                //                 'Beaumont, TX 77701',
                //                 style: smallTextMedium,
                //               ),
                //               SizedBox(
                //                 height: 1.h,
                //               ),
                //               const Text(
                //                 'Lat : 53.751959         Log : 14.238281',
                //                 style: smallTextMedium,
                //               ),
                //             ],
                //           ));
                //     }),
              ]),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          AddVehicleDocument(id: widget.userVehicle.id)))
              .then((added) {
            if (added != null && added) {
              setState(() {});
            }
          });
        },
        label: Text(
          'Add Document',
          style: normalTextBold.copyWith(color: white),
        ),
        icon: const Icon(Icons.add),
        elevation: 0,
        backgroundColor: primary1,
        extendedPadding: EdgeInsets.symmetric(horizontal: 25.w),
      ),
    );
  }

  Future<VehicleDocumentsModel> getVehicleDocuments() async {
    APICalls apiCalls = APICalls(
        path: '$vehicleDocumentURL/${widget.userVehicle.id}', body: {});
    Map<String, dynamic> vehicleDocs = {};
    await apiCalls.getData().then((response) {
      print(response);
      if (response != null) {
        vehicleDocs = response;
      }
    });
    return VehicleDocumentsModel.fromJSON(json: vehicleDocs);
  }

  showVehicleDoc(VehicleDocumentModel vehicle) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          scrollable: true,
          title: const Text('Document Details'),
          content: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Document Name', style: normalTextBold),
                  Text(
                    vehicle.name,
                    style: normalTextRegular,
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Document Number / ID', style: normalTextBold),
                  Text(
                    vehicle.documentNumber,
                    style: normalTextRegular,
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Document type", style: normalTextBold),
                  Text(
                    vehicle.documentType,
                    style: normalTextRegular,
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Expiry Date', style: normalTextBold),
                  Text(
                    DateFormat('dd MMM yyyy').format(vehicle.expiryDate),
                    style: normalTextRegular,
                  )
                ],
              ),
              const Text('Front Image'),
              Image.network(Constants.baseMediaURL + vehicle.frontImg),
              const Text('Back Image'),
              Image.network(Constants.baseMediaURL + vehicle.backImg),
            ],
          ),
          actions: [
            ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('OK')),
          ],
        );
      },
    );
  }

  Future<bool> deleteDoc(String id) async {
    bool deleted = false;
    APICalls apiCalls = APICalls(path: '$vehicleDocumentURL/$id', body: {});
    await apiCalls.deleteData().then((response) {
      print(response);
      if (response != null &&
          response.containsKey('status') &&
          response['status'] != null) {
        deleted = response['status'];
      }
    });
    return deleted;
  }
}

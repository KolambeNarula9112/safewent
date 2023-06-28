import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/api/api_urls.dart';

import '../../api/api_calls.dart';
import '../../models/vehicles/vehicle_brand_model.dart';
import '../../models/vehicles/vehicle_model_model.dart';
import '../../models/vehicles/vehicle_type_model.dart';
import '../../styles/styles.dart';

class AddVehicleScreen extends StatefulWidget {
  VehicleTypeRequest vehicleTypeRequest;
  VehicleBrandRequest vehicleBrandRequest;
  VehicleModelRequest vehicleModelRequest;

  AddVehicleScreen(this.vehicleTypeRequest, this.vehicleBrandRequest,
      this.vehicleModelRequest,
      {Key? key})
      : super(key: key);

  @override
  State<AddVehicleScreen> createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen> {
  late String vehicleTypeId;
  late String vehicleBrandId;
  late String vehicleModelId;

  late List<VehicleBrand> filteredVehicleBrands;
  late List<VehicleModel> filteredVehicleModels;

  TextEditingController registrationNumberController = TextEditingController();
  String errorText = '';

  void updateVehicleBrand() {
    filteredVehicleBrands = [];
    for (int i = 0; i < widget.vehicleBrandRequest.data.length; i++) {
      if (widget.vehicleBrandRequest.data[i].vehicleTypeId == vehicleTypeId) {
        filteredVehicleBrands.add(widget.vehicleBrandRequest.data[i]);
      }
    }
    vehicleBrandId =
        filteredVehicleBrands.isNotEmpty ? filteredVehicleBrands[0].id : '';
    updateVehicleModel();
  }

  void updateVehicleModel() {
    filteredVehicleModels = [];
    for (int i = 0; i < widget.vehicleModelRequest.data.length; i++) {
      if (widget.vehicleModelRequest.data[i].vehicleBrandId == vehicleBrandId) {
        filteredVehicleModels.add(widget.vehicleModelRequest.data[i]);
      }
    }
    vehicleModelId =
        filteredVehicleModels.isNotEmpty ? filteredVehicleModels[0].id : '';
  }

  @override
  void initState() {
    vehicleTypeId = widget.vehicleTypeRequest.data[0].id;
    updateVehicleBrand();
    updateVehicleModel();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(5.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Align(
              //   alignment: Alignment.center,
              //   child: CircleAvatar(
              //     backgroundColor: cancel1,
              //     radius: 20.w,
              //   ),
              // ),
              Text(
                'Vehicle Type',
                style: smallTextMedium.copyWith(color: gray3),
              ),
              Container(
                width: 90.w,
                height: 7.h,
                margin: EdgeInsets.only(top: 1.h, bottom: 2.h),
                padding: EdgeInsets.all(1.h),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton(
                    value: vehicleTypeId,
                    style: smallTextRegular.copyWith(color: gray3),
                    items: widget.vehicleTypeRequest.data
                        .map<DropdownMenuItem<String>>((VehicleType vhType) {
                      return DropdownMenuItem<String>(
                        value: vhType.id,
                        child: Text(vhType.name),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          vehicleTypeId = value;
                        });
                        updateVehicleBrand();
                      }
                    },
                  ),
                ),
              ),
              Text(
                'Select Vehicle Brand',
                style: smallTextMedium.copyWith(color: gray3),
              ),
              Container(
                width: 90.w,
                height: 7.h,
                margin: EdgeInsets.only(top: 1.h, bottom: 2.h),
                padding: EdgeInsets.all(1.h),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton(
                    value: vehicleBrandId,
                    style: smallTextRegular.copyWith(color: gray3),
                    items: filteredVehicleBrands
                        .map<DropdownMenuItem<String>>((VehicleBrand vhBrand) {
                      return DropdownMenuItem<String>(
                        value: vhBrand.id,
                        child: Text(vhBrand.name),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          vehicleBrandId = value;
                        });
                        updateVehicleModel();
                      }
                    },
                  ),
                ),
              ),
              Text(
                'Select Vehicle Model',
                style: smallTextMedium.copyWith(color: gray3),
              ),
              Container(
                width: 90.w,
                height: 7.h,
                margin: EdgeInsets.only(top: 1.h, bottom: 2.h),
                padding: EdgeInsets.all(1.h),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton(
                    value: vehicleModelId,
                    style: smallTextRegular.copyWith(color: gray3),
                    items: filteredVehicleModels
                        .map<DropdownMenuItem<String>>((VehicleModel vhModel) {
                      return DropdownMenuItem<String>(
                        value: vhModel.id,
                        child: Text(vhModel.name),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          vehicleModelId = value;
                        });
                      }
                    },
                  ),
                ),
              ),
              Text(
                'Reg. Number',
                style: smallTextMedium.copyWith(color: gray3),
              ),
              Container(
                width: 90.w,
                height: 7.h,
                margin: EdgeInsets.only(top: 1.h, bottom: 6.h),
                padding: EdgeInsets.all(1.h),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: registrationNumberController,
                  decoration: InputDecoration(
                      hintText: 'Enter registration number',
                      hintStyle: smallTextMedium.copyWith(color: gray3),
                      border: InputBorder.none),
                ),
              ),
              Center(
                child: Text(
                  errorText,
                  style: normalTextSemiBold.copyWith(color: cancel1),
                ),
              )
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: createUserVehicle,
        label: Text(
          'Save',
          style: normalTextBold.copyWith(color: white),
        ),
        elevation: 0,
        backgroundColor: primary1,
        extendedPadding: EdgeInsets.symmetric(horizontal: 35.w),
      ),
    );
  }

  Future<void> createUserVehicle() async {
    if (registrationNumberController.text.trim().isNotEmpty) {
      APICalls apiCalls = APICalls(path: userVehicleURL, body: {
        "vehicleTypeId": vehicleTypeId,
        "vehicleBrandId": vehicleBrandId,
        "vehicleModelId": vehicleModelId,
        "registrationNumber": registrationNumberController.text.trim(),
      });
      try {
        var response = await apiCalls.postData();
        if (response!.containsKey('status') &&
            response['status'].toString().toLowerCase() == "success") {
          Navigator.of(context).pop(true);
        } else {
          setState(() {
            errorText = response['message'];
          });
        }
      } catch (e) {
        print('Exception while calling CREATE BLOOD REQUEST API: $e');
      }
    } else {
      setState(() {
        errorText = "Please enter registration number";
      });
    }
  }
}

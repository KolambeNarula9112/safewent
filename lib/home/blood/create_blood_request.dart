import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/api/api_urls.dart';
import 'package:softwent/home/blood/blood_request_created.dart';
import 'package:softwent/home/blood/pick_location.dart';
import 'package:softwent/home/blood/pick_map_location.dart';
import 'package:softwent/models/blood/create_blood_request_model.dart';
import '../../api/api_calls.dart';
import '../../styles/styles.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:location_picker_flutter_map/location_picker_flutter_map.dart';


class CreateBloodRequestScreen extends StatefulWidget {
  const CreateBloodRequestScreen({Key? key, required this.created}) : super(key: key);

  final VoidCallback created;
  @override
  State<CreateBloodRequestScreen> createState() => _CreateBloodRequestScreenState();
}

class _CreateBloodRequestScreenState extends State<CreateBloodRequestScreen> {
  String bloodGroup = 'Select Blood Group';
  TextEditingController msg = TextEditingController();
  String latitude = '';
  String longitude = '';
  var location;

  late CreateBloodRequestModel createBloodRequestModel;

  @override
  void dispose() {
    // TODO: implement dispose
    msg.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_outlined, color: black,),
          onPressed: (){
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
              const Text('Select Blood Group Request', style: smallTextMedium),
              Container(
                width: 90.w,
                height: 7.h,
                margin: EdgeInsets.symmetric(vertical: 2.h),
                padding: EdgeInsets.all(1.h),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton(
                    value: bloodGroup,
                    style: smallTextRegular.copyWith(color: gray3),
                    items: [
                      'Select Blood Group' , 'A+', 'A-', 'B+','B-','O+','O-','AB+','AB-'
                    ].map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null){
                        setState(() {
                          bloodGroup = value;
                        });
                      }
                    },
                  ),
                ),
              ),
              const Text('Add Message', style: smallTextMedium),
              Container(
                width: 90.w,
                height: 20.h,
                margin: EdgeInsets.symmetric(vertical: 2.h),
                padding: EdgeInsets.all(2.h),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: gray9, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: msg,
                  style: smallTextMedium,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintStyle: smallTextRegular.copyWith(color: gray3),
                    hintText: 'Description',
                  ),
                  keyboardType: TextInputType.text,
                  onSubmitted: (s) {
                    msg.text = s;
                  },
                  maxLines: 5,
                ),
              ),
              const Text('Select Location', style: smallTextMedium),
              GestureDetector(
                onTap: ()async {
                  // Navigator.push(context, MaterialPageRoute(builder: (context) => PickLocationScreen()));
                  await Navigator.push(
                      context, MaterialPageRoute(
                      builder: (context) => MapLocationPickerScreen())
                  ).then((location) {
                    if (location!=null){
                      setState(() {
                        longitude = (location.result.geometry?.location.lng).toString();
                        latitude = (location.result.geometry?.location.lat).toString();
                      });
                    }
                  });
                },
                child: Container(
                  width: 90.w,
                  height: 7.h,
                  margin: EdgeInsets.symmetric(vertical: 2.h),
                  padding: EdgeInsets.all(1.h),
                  decoration: BoxDecoration(
                    color: background,
                    border: Border.all(color: gray9, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        latitude == '' || longitude == ''
                            ? 'Select'
                            : 'LAT: $latitude LNG:$longitude',
                        style: smallTextRegular,
                      ),
                      const Icon(Icons.gps_fixed),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        elevation: 0,
        backgroundColor: primary1,
        onPressed: () async {
          await checkCreateBloodRequest().then((bloodRequestCreated){
            if (bloodRequestCreated){
              widget.created();
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const BloodRequestCreated()));
            }
          });
        },
        label : Text('Create', style: normalTextBold.copyWith(color: white),),
        extendedPadding: EdgeInsets.symmetric(horizontal: 35.w),
      ),
    );
  }

  Future<bool> checkCreateBloodRequest()async{
    if (bloodGroup == 'Select Blood Group'){
      ScaffoldMessenger.of(context).
      showSnackBar(
          const SnackBar(
              content: Text('Blood Group not selected!')
          ),
      );
      return false;
    }
    else if(msg.text.isEmpty){
      ScaffoldMessenger.of(context).
      showSnackBar(
          const SnackBar(
              content: Text('No Message added!')
          ),
      );
      return false;
    }
    else if ( latitude == '' || longitude == ''){
      ScaffoldMessenger.of(context).
      showSnackBar(
        const SnackBar(
            content: Text('Location not Picked!')
        ),
      );
      return false;
    }
    return await createBloodRequest();
  }

  Future<bool> createBloodRequest () async {
    APICalls apiCalls = APICalls(
      path: bloodRequestsURL,
      body: {
        "bloodGroup": bloodGroup,
        "message": msg.text,
        "locationLatitude": latitude,
        "locationLongitude": longitude,
      }
    );
    try{
      var response = await apiCalls.postData();

      createBloodRequestModel = CreateBloodRequestModel.fromJSON(json: response!);

      // print(response);

      return createBloodRequestModel.status == 'Success';
    } catch (e){
      print('Exception while calling CREATE BLOOD REQUEST API: $e');
      return false;
    }
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/styles/styles.dart';
import 'dart:io';

class AddVehicleDocument extends StatefulWidget {
  const AddVehicleDocument({Key? key}) : super(key: key);

  @override
  State<AddVehicleDocument> createState() => _AddVehicleDocumentState();
}

class _AddVehicleDocumentState extends State<AddVehicleDocument> {
  final TextEditingController vehicleNameTC = TextEditingController();
  final TextEditingController vehicleNumberTC = TextEditingController();
  final TextEditingController vehicleExpiryTC = TextEditingController();
  DateTime? expiryDate;

  final ImagePicker _imagePicker = ImagePicker();

  XFile? frontimg;
  XFile? backimg;

  @override
  void dispose() {
    vehicleExpiryTC.dispose();
    vehicleNumberTC.dispose();
    vehicleNameTC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Add Documents'),
          backgroundColor: primary1,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                TextField(
                  controller: vehicleNameTC,
                  decoration: const InputDecoration(
                    filled: true,
                    hintText: 'Vehicle Name / Model',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 1,
                ),
                const SizedBox(height: 20,),

                TextField(
                  controller: vehicleNumberTC,
                  decoration: const InputDecoration(
                    filled: true,
                    hintText: 'Vehicle Number',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 1,
                ),
                const SizedBox(height: 20,),
                TextField(
                  controller: vehicleExpiryTC,
                  readOnly: true,
                  decoration: const InputDecoration(
                    filled: true,
                    hintText: 'Expiry Date',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 1,
                  onTap: ()async{
                    await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 50*365))
                    ).then((expDate){
                      if (expDate != null){
                        expiryDate = expDate;
                        vehicleExpiryTC.text = DateFormat('dd MMM yyyy').format(expiryDate!);
                      }
                    });
                  },
                ),
                const SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        const Text('Vehicle Image (Front)', style: smallTextMedium),
                        const SizedBox(height: 10,),
                        GestureDetector(
                          onTap: ()async{
                            await pickImage().then((img) {
                              print(img);
                              if (img!=null){
                                setState(() {
                                  frontimg = img;
                                });
                              }
                            });

                          },
                          child: Container(
                            width: 50.w - 40,
                            height: 50.w - 40,
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              border: Border.all(color: gray4, width: 2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            alignment: Alignment.center,
                            child: frontimg != null
                                ? Image.file(
                                    File(frontimg!.path),
                                    fit: BoxFit.cover,
                                  )
                                : Icon(
                                    Icons.cloud_upload_outlined,
                                    size: 5.h,
                                  ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 10,),
                    Column(
                      children: [
                        const Text('Vehicle Image (Rear)', style: smallTextMedium,),
                        const SizedBox(height: 10,),
                        GestureDetector(
                          onTap: ()async{
                            await pickImage().then((img) {
                              if (img!=null){
                                setState(() {
                                  backimg = img;
                                });
                              }
                            });
                          },
                          child: Container(
                            width: 50.w - 40,
                            height: 50.w - 40,
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              border: Border.all(color: gray4, width: 2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            alignment: Alignment.center,
                            child: backimg != null
                                ? Image.file(
                              File(backimg!.path),
                              fit: BoxFit.cover,
                            )
                                : Icon(
                              Icons.cloud_upload_outlined,
                              size: 5.h,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: FloatingActionButton.extended(
          onPressed: (){},
          elevation: 0,
          icon: const Icon(Icons.check),
          label: const Text('SAVE DOCUMENT'),
          backgroundColor: primary1,
          extendedPadding: EdgeInsets.symmetric(horizontal: 10.w),
        ),
      ),
    );
  }

  Future<XFile?> pickImage() async {
    XFile? img;
    await showModalBottomSheet<XFile?>(
        context: context,
        builder: (context) {
          return Container(
            height: 20.h,
            color: gray2,
            padding: EdgeInsets.all(2.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () async {

                        try {
                          await _imagePicker.pickImage(
                              source: ImageSource.gallery).then((value) {
                                Navigator.of(context).pop(value);
                          });
                        } on PlatformException catch (e) {
                          print(
                              'Image could not be picked. Platform Exception : $e');
                        }
                      },
                      icon: const Icon(
                        Icons.image,
                        color: white,
                        size: 40,
                      ),
                    ),
                    SizedBox(
                      height: 1.h,
                    ),
                    Text(
                      'From Gallery',
                      style: smallTextSemiBold.copyWith(color: white),
                    ),
                  ],
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () async {

                        try {
                          await _imagePicker.pickImage(
                              source: ImageSource.camera).then((value)  {
                                Navigator.of(context).pop(value);
                          });

                        } on PlatformException catch (e) {
                          print(
                              'Image could not be picked. Platform Exception : $e');
                        }
                      },
                      icon: const Icon(
                        Icons.camera,
                        color: white,
                        size: 40,
                      ),
                    ),
                    SizedBox(
                      height: 1.h,
                    ),
                    Text(
                      'From Camera',
                      style: smallTextSemiBold.copyWith(color: white),
                    ),
                  ],
                ),
              ],
            ),
          );
        }
        ).then(
            (value) {img = value;}
    );

    print("pickImage");
    print(img);
    return img;
  }
}

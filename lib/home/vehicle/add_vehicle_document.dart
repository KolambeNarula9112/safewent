import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/api/api_calls.dart';
import 'package:softwent/api/api_urls.dart';
import 'package:softwent/styles/styles.dart';
import 'dart:io';

class AddVehicleDocument extends StatefulWidget {
  const AddVehicleDocument({Key? key, required this.id}) : super(key: key);
  final String id;

  @override
  State<AddVehicleDocument> createState() => _AddVehicleDocumentState();
}

class _AddVehicleDocumentState extends State<AddVehicleDocument> {
  final TextEditingController docNameTC = TextEditingController();
  final TextEditingController docNumberTC = TextEditingController();
  final TextEditingController docTypeTC = TextEditingController();
  final TextEditingController docExpiryTC = TextEditingController();
  DateTime? expiryDate;

  final ImagePicker _imagePicker = ImagePicker();

  XFile? frontimg;
  XFile? backimg;

  @override
  void dispose() {
    docExpiryTC.dispose();
    docNumberTC.dispose();
    docNameTC.dispose();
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
                  controller: docNameTC,
                  decoration: const InputDecoration(
                    filled: true,
                    hintText: 'Document Name',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 1,
                ),
                const SizedBox(height: 20,),

                TextField(
                  controller: docNumberTC,
                  decoration: const InputDecoration(
                    filled: true,
                    hintText: 'Document Number / ID',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 1,
                ),
                const SizedBox(height: 20,),
                TextField(
                  controller: docExpiryTC,
                  readOnly: true,
                  decoration: const InputDecoration(
                    filled: true,
                    hintText: 'Document Expiry Date',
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
                        docExpiryTC.text = DateFormat('dd MMM yyyy').format(expiryDate!);
                      }
                    });
                  },
                ),
                const SizedBox(height: 20,),
                TextField(
                  controller: docTypeTC,
                  decoration: const InputDecoration(
                    filled: true,
                    hintText: 'Vehicle Type',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 1,
                ),

                const SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        const Text('Document Image (Front)', style: smallTextMedium),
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
                        const Text('Document Image (Rear)', style: smallTextMedium,),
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
          onPressed: ()async{
            if (checkUploadDocument()){
              await uploadDocument().then(
                (uploaded){
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(uploaded ? 'Document Uploaded' : 'Something Went Wrong.')
                    )
                  );
                  Navigator.of(context).pop(uploaded);
                }
              );
            }
          },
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

  bool checkUploadDocument(){
    bool ready = true;
    String reason = '';
    if (docNameTC.text.isEmpty){
      ready = false;
      reason = 'Document Name is required !';
    } else if (docNumberTC.text.isEmpty){
      ready = false;
      reason = 'Document Number / ID is required !';
    } else if (docExpiryTC.text.isEmpty){
      ready = false;
      reason = 'Document Expiry Date is required!';
    } else if (frontimg == null){
      ready = false;
      reason = 'Document Front Image is required !';
    } else if (backimg == null){
      ready = false;
      reason = 'Document Rear Image is required !';
    }
    if (!ready){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(reason), backgroundColor: cancel1,));
    }
    return ready;
  }

  Future<bool> uploadDocument()async{
    bool uploaded = false;

    APICalls apiCalls = APICalls(path: vehicleDocumentURL, body: {
      "name" : docNameTC.text,
      "userVehicleId":widget.id,
      "documentNumber" : docNumberTC.text,
      "documentType" : docTypeTC.text,
      "expiryDate" : expiryDate.toString(),
    });

    Map<String, dynamic> docResponse = {};
    await apiCalls.postReqFormData(
      files: {
        "frontImg":frontimg!.path,
        "backImg":backimg!.path,
      }).then((response){
        if (response!= null){
          docResponse = response;
        }
    });
    if (docResponse.containsKey('status') && docResponse['status']!= null){
      uploaded = docResponse['status'];
    }
    print(docResponse);
    return uploaded;
  }

}

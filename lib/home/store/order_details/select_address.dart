import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:softwent/home/store/order_details/add_address.dart';
import 'package:softwent/models/store/get_address_model.dart';

import '../../../api/api_calls.dart';
import '../../../api/api_urls.dart';
import '../../../styles/styles.dart';

class SelectAddressScreen extends StatefulWidget {
  SelectAddressScreen({Key? key, required this.addresses}) : super(key: key);
  GetAddressModel addresses;

  @override
  State<SelectAddressScreen> createState() => _SelectAddressScreenState();
}

class _SelectAddressScreenState extends State<SelectAddressScreen> {
  int seletedAddressIndex = 0;

  bool addressesFetched = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Address',
          style: heading5,
        ),
        backgroundColor: gray10,
        elevation: 0,
        leadingWidth: 30,
        leading: IconButton(
          icon: const Icon(
            Icons.chevron_left,
            color: gray3,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 5.w, left: 5.w, right: 5.w, bottom: 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ElevatedButton.icon(
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AddAddressScreen()),
                ).then((added) async {
                  if (added != null) {
                    if (added) {
                      await getAddresses();
                    }
                  }
                });
              },
              icon: const Icon(
                Icons.add,
                color: primary1,
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: primary10,
                side: const BorderSide(color: primary5),
                elevation: 0,
                shape: const StadiumBorder(),
              ),
              label: Text(
                'Add Address',
                style: normalTextMedium.copyWith(color: primary1),
              ),
            ),
            addressesFetched
                ? Flexible(
                    child: ListView.builder(
                        itemCount: widget.addresses.data.length,
                        shrinkWrap: true,
                        itemBuilder: (context, i) {
                          return Container(
                            padding: EdgeInsets.symmetric(vertical: 5.w),
                            decoration: const BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(color: gray4, width: 1)),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Radio(
                                  value: i,
                                  groupValue: seletedAddressIndex,
                                  onChanged: (value) {
                                    if (value != null) {
                                      setState(() {
                                        seletedAddressIndex = value;
                                      });
                                    }
                                  },
                                ),
                                SizedBox(
                                  width: 70.w,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        widget.addresses.data[i].addressType,
                                        style: normalTextMedium,
                                      ),
                                      SizedBox(
                                        height: 1.h,
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Icon(Icons.person),
                                          Flexible(
                                              child: Text(
                                            widget
                                                .addresses.data[i].addressName,
                                            style: smallTextMedium.copyWith(
                                                color: gray3),
                                          )),
                                        ],
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Icon(Icons.pin_drop),
                                          Flexible(
                                            child: Text(
                                              '${widget.addresses.data[i].streetAdd}, ${widget.addresses.data[i].city}, ${widget.addresses.data[i].state}',
                                              style: smallTextMedium.copyWith(
                                                  color: gray3),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Icon(Icons.grid_3x3),
                                          Flexible(
                                            child: Text(
                                              'PIN: ${widget.addresses.data[i].pincode}',
                                              style: smallTextMedium.copyWith(
                                                  color: gray3),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Icon(Icons.phone),
                                          Text(
                                            widget
                                                .addresses.data[i].mobilenumber,
                                            style: smallTextMedium.copyWith(
                                                color: gray3),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                  )
                : const CircularProgressIndicator(),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primary1,
        onPressed: () {
          Navigator.of(context).pop(widget.addresses.data[seletedAddressIndex]);
        },
        label: Text(
          'Select',
          style: normalTextBold.copyWith(color: white),
        ),
        extendedPadding: EdgeInsets.symmetric(horizontal: 30.w),
      ),
    );
  }

  getAddresses() async {
    setState(() {
      addressesFetched = false;
    });
    APICalls apiCalls = APICalls(path: myaddressesURL, body: {});
    try {
      var response = await apiCalls.getData();
      print('GET ADDRESSES : $response');
      var updatedAddresses = GetAddressModel.fromJSON(json: response!);

      if (mounted) {
        setState(() {
          widget.addresses = updatedAddresses;
          addressesFetched = true;
        });
      }
    } catch (e) {
      print(
          'Exception while calling GET ADDRESS API in select_address.dart : $e');
    }
  }
}

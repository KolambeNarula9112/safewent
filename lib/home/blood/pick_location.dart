// import 'package:flutter/material.dart';
// // import 'package:location_picker_flutter_map/location_picker_flutter_map.dart';
// import 'package:softwent/styles/styles.dart';
//
// class PickLocationScreen extends StatefulWidget {
//   const PickLocationScreen({Key? key}) : super(key: key);
//
//   @override
//   State<PickLocationScreen> createState() => _PickLocationScreenState();
// }
//
// class _PickLocationScreenState extends State<PickLocationScreen> {
//   // late PickedData location;
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: FlutterLocationPicker(
//             initPosition: LatLong(28, 77),
//             selectLocationButtonStyle: ButtonStyle(
//               backgroundColor: MaterialStateProperty.all(primary1),
//             ),
//             searchBarBackgroundColor: primary9,
//             showLocationController: false,
//             zoomButtonsBackgroundColor: primary1,
//             selectLocationButtonText: 'Set Current Location',
//             mapLoadingBackgroundColor: Colors.transparent,
//             initZoom: 11,
//             minZoomLevel: 2,
//             maxZoomLevel: 18,
//             trackMyPosition: true,
//             onError: (e) => print(e),
//             onPicked: (pickedData) {
//               location = pickedData;
//               print(pickedData.latLong.latitude);
//               print(pickedData.latLong.longitude);
//               print(pickedData.address);
//               print(pickedData.addressData['country']);
//             }),
//       ),
//     );
//   }
// }

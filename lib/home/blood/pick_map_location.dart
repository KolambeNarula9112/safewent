import 'package:flutter/material.dart';
import 'package:map_location_picker/map_location_picker.dart';


class MapLocationPickerScreen extends StatefulWidget {
  const MapLocationPickerScreen({super.key});

  @override
  State<MapLocationPickerScreen> createState() => _MapLocationPickerScreenState();
}

class _MapLocationPickerScreenState extends State<MapLocationPickerScreen> {
  Prediction? initialValue;

  final TextEditingController _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Container(
          //   child: PlacesAutocomplete(

          //     searchController: _controller,
          //     apiKey: "AIzaSyBZFBvf9kj1_V5z1O9hGxFVwfhk9tYp5rs",
          //     mounted: mounted,
          //     showBackButton: true,
          //     topCardMargin: EdgeInsets.zero,
          //     onGetDetailsByPlaceId: (PlacesDetailsResponse? result) {
          //       if (result != null) {
          //         result.result.geometry?.location.lat;
          //         result.result.geometry?.location.lng;
          //         Navigator.of(context).pop(result);
          //       }
          //     },
          //   ),
          // ),
        ],
      ),
    );
  }
}


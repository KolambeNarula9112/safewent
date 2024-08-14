import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:share/share.dart';
import 'package:softwent/api/api_calls.dart';
import 'package:softwent/api/api_urls.dart';
import 'package:softwent/home/groups/group_details.dart';
import 'package:softwent/home/home.dart';
import 'package:softwent/main.dart';

import '../../styles/styles.dart';

class MapScreen extends StatefulWidget {
  final String groupName;
  final String groupId;

  const MapScreen({Key? key, required this.groupName, required this.groupId})
      : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}
// class MapScreen extends StatefulWidget {
//     late final String groupName;
//   late final String groupId;
//   @override
//   _MapScreenState createState() => _MapScreenState();
// }

class _MapScreenState extends State<MapScreen> {
  Timer? _timer;
  Timer? _movingPointerTimer;
  Position? _currentPosition;
  GoogleMapController? _mapController;
  bool buttonTapped = false;
  String _locationMessage = "";
  LatLng _movingPosition =
      LatLng(37.7749, -122.4194); // Initial position for the moving marker
  Set<Marker> _markers = {}; // Set to hold markers
  bool isLoading = true;
  List<Map<String, dynamic>> groupNames = [];
  Set<String> groupNameSet = {};

  @override
  void initState() {
    super.initState();
    startPeriodicTask();
    _getCurrentLocation();
    _startMovingPointer(); // Start moving pointer
  }

  @override
  void dispose() {
    _timer?.cancel();
    _movingPointerTimer?.cancel(); // Cancel the moving pointer timer
    WebSocketService().dispose(); // Close WebSocket connection
    super.dispose();
  }

  void startPeriodicTask() {
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) async {
      if (_currentPosition != null) {
        print(
            "Background task executed at ${DateTime.now()} with location: Lat: ${_currentPosition!.latitude}, Lng: ${_currentPosition!.longitude}");
      } else {
        print(
            "Background task executed at ${DateTime.now()} but location is not available");
      }
    });
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print('Location services are disabled.');
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print('Location permissions are denied');
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      print(
          'Location permissions are permanently denied, we cannot request permissions.');
      return;
    }

    Position position = await Geolocator.getCurrentPosition();
    setState(() {
      _currentPosition = position;
      _locationMessage =
          "Lat: ${position.latitude}, Lng: ${position.longitude}";
      // Update the initial moving position
      _movingPosition = LatLng(position.latitude, position.longitude);
      _markers.add(Marker(
        markerId: MarkerId('current_location'),
        position: _movingPosition,
        infoWindow: InfoWindow(title: 'Current Location'),
      ));
    });

    if (_mapController != null) {
      _mapController!.animateCamera(CameraUpdate.newLatLng(
          LatLng(position.latitude, position.longitude)));
    }
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
    setState(() {
      // Add the initial marker when the map is created
      _markers.add(Marker(
        markerId: MarkerId('moving_marker'),
        position: _movingPosition,
        infoWindow: InfoWindow(title: 'Moving Pointer'),
      ));
    });
  }

  void _startMovingPointer() {
    _movingPointerTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      setState(() {
        // Update the moving position (for example, moving it in a circular path)
        _movingPosition = LatLng(
          _movingPosition.latitude + 0.0001, // Change latitude slightly
          _movingPosition.longitude + 0.0001, // Change longitude slightly
        );

        // Update the marker position
        _markers.removeWhere((marker) =>
            marker.markerId.value == 'moving_marker'); // Remove the old marker
        _markers.add(Marker(
          markerId: MarkerId('moving_marker'),
          position: _movingPosition,
          infoWindow: InfoWindow(title: 'Moving Pointer'),
        ));
      });
    });
  }

  void _shareLocation() {
    if (_currentPosition != null) {
      String text =
          'Check out my current location: Lat: ${_currentPosition!.latitude}, Lng: ${_currentPosition!.longitude}';
      Share.share(text);
      _sendLocationToServer(); // Send location to WebSocket
    } else {
      print('Current position is not available for sharing.');
    }
  }

  void _sendLocationToServer() {
    if (_currentPosition != null) {
      final locationMessage =
          'Lat: ${_currentPosition!.latitude}, Lng: ${_currentPosition!.longitude}';
      WebSocketService().socket.emit(
          'location-update', locationMessage); // Emit the message to the server
    }
  }

  void onSelected(BuildContext context, int item) {
    switch (item) {
      case 0:
        print('Edit Group clicked');
        break;
      case 1:
        print('Delete Group clicked');
        break;
      case 2:
        print('Leave Group clicked');
        break;
    }
  }

  Future<bool> deleteGroup(String groupId) async {
    bool groupDeleted = false;
    APICalls apiCalls = APICalls(path: '$deletegroup/$groupId', body: {});

    final response = await apiCalls.deleteData();
    if (response != null && response.containsKey('success')) {
      if (response['success'] == true) {
        groupDeleted = true;
        print('Group Deleted successfully:$groupId');
      } else {
        print('Failed to delete group: ${response['message']}');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response['message'])),
        );
      }
    } else {
      print('Error deleting group');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to delete group')),
      );
    }
    return groupDeleted;
  }

  Future<bool> deleteGroupAndNavigate() async {
    bool success = await deleteGroup(widget.groupId);

    if (success) {
      // Show a loading indicator before navigating
      setState(() {
        isLoading = true;
      });
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            content: Row(
              children: [
                CircularProgressIndicator(),
                SizedBox(width: 20),
                Text("Loading..."),
              ],
            ),
          );
        },
      );
      // await Future.delayed(const Duration(seconds: 2)); // Simulate loading time

      // Pop the current screen and then the previous screen
     Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => Home(initialIndex: 1,), // Replace with the desired screen
      ),
    );
      // Navigate to the GroupsScreen
    }

    setState(() {
      isLoading = false; // Stop loading
    });

    return success;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                buttonTapped = true;
              });
              showMenu(
                context: context,
                position: const RelativeRect.fromLTRB(100, 80, 0, 0),
                items: [
                  const PopupMenuItem<int>(
                    value: 0,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Icon(Icons.edit_outlined, color: Colors.black),
                            SizedBox(width: 8),
                            Text('Edit Group'),
                          ],
                        ),
                        Divider(),
                      ],
                    ),
                  ),
                  PopupMenuItem<int>(
                    value: 1,
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: () async {
                            print("delete");
                            bool success =
                                await deleteGroupAndNavigate(); // Now it correctly returns a bool

                            if (success) {
                              setState(() {
                                groupNameSet
                                    .remove(widget.groupId.toLowerCase());
                                groupNameSet
                                    .remove(widget.groupName.toLowerCase());
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Group Deleted'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Failed to delete group'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          },
                          child: Row(
                            children: [
                              Icon(Icons.delete_outline_outlined,
                                  color: Colors.black),
                              SizedBox(width: 8),
                              Text('Delete Group'),
                            ],
                          ),
                        ),
                        Divider(),
                      ],
                    ),
                  ),
                  PopupMenuItem<int>(
                    value: 2,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: Row(
                            children: [
                              Image.asset('assets/images/leavee.png'),
                              const SizedBox(width: 8),
                              const Text('Leave Group'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                constraints: const BoxConstraints(
                  minWidth: 90,
                  maxWidth: 150,
                  maxHeight: 145,
                  minHeight: 50,
                ),
                color: Colors.white,
              ).then((value) {
                // Handle the selected value
                if (value != null) {
                  onSelected(context, value);
                }

                setState(() {
                  buttonTapped = false;
                });
              });
            },
            icon: const Icon(Icons.more_vert_sharp, size: 24),
          ),
        ],
      ),
      body: _currentPosition == null
          ? const Center(child: CircularProgressIndicator())
          : Opacity(
              opacity: buttonTapped ? 0.5 : 1.0,
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 150, bottom: 140, left: 20, right: 20),
                    child: GoogleMap(
                      onMapCreated: _onMapCreated,
                      initialCameraPosition: CameraPosition(
                        target: LatLng(_currentPosition!.latitude,
                            _currentPosition!.longitude),
                        zoom: 14.0,
                      ),
                      myLocationEnabled: true,
                      myLocationButtonEnabled: true,
                      markers: _markers,
                    ),
                  ),
                  Positioned(
                    top: 10,
                    left: 20,
                    right: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: CircleAvatar(
                                radius: 20,
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Text(
                              widget.groupName,
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Divider(
                          color: Colors.grey.withOpacity(0.2),
                          thickness: 1,
                          indent: 18,
                          endIndent: 18,
                        ),
                        const Padding(
                          padding: EdgeInsets.only(left: 18),
                          child: Row(
                            children: [
                              Icon(Icons.location_on_outlined, size: 14),
                              SizedBox(
                                width: 3,
                              ),
                              Text(
                                "Location Share",
                                style: TextStyle(fontSize: 14),
                              )
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 6, right: 5),
                              child: CircleAvatar(
                                radius: 18,
                                backgroundColor: primary1,
                                child: IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            GroupDetailsScreen(
                                          groupName: widget.groupName,
                                          groupId: widget.groupId,
                                        ),
                                      ),
                                    );
                                  },
                                  icon: Transform.translate(
                                    offset: const Offset(-7, -7),
                                    child: const Icon(
                                      Icons.add,
                                      color: Colors.white,
                                      size: 35,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const CircleAvatar(
                              radius: 18,
                              backgroundColor:
                                  Colors.green, // Replace with primary10
                            ),
                            const CircleAvatar(
                              radius: 18,
                              backgroundColor:
                                  Colors.green, // Replace with primary10
                            ),
                            const CircleAvatar(
                              radius: 18,
                              backgroundColor:
                                  Colors.green, // Replace with primary10
                            ),
                            const Spacer(),
                            const Align(
                              widthFactor: 0.5,
                              child: CircleAvatar(
                                radius: 18,
                                backgroundColor: Colors.amber,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Align(
                              widthFactor: 0.5,
                              child: CircleAvatar(
                                radius: 18,
                                backgroundColor: Colors.red,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Align(
                              widthFactor: 0.5,
                              child: CircleAvatar(
                                radius: 18,
                                backgroundColor: Colors.amber,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 140,
                    left: 20,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: <Widget>[
                        Text(_locationMessage),
                        ElevatedButton(
                          onPressed: _shareLocation,
                          child: const Text("Share Location"),
                        ),
                        // Display WebSocket messages
                        StreamBuilder<String>(
                          stream: WebSocketService()
                              .coords
                              .stream, // Use the stream from WebSocketService
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return CircularProgressIndicator();
                            }
                            return Text(
                                snapshot.hasData ? '${snapshot.data}' : '');
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

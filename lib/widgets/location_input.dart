// import 'dart:convert';
// import 'package:favorite_places/models/place.dart';
// import 'package:favorite_places/screens/map.dart';
// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:location/location.dart';
// import 'package:http/http.dart' as http;

// class LocationInput extends StatefulWidget {
//   const LocationInput({super.key, required this.onSelectLocation});

//   final void Function(PlaceLocation location) onSelectLocation;

//   @override
//   State<LocationInput> createState() => _LocationInputState();
// }

// class _LocationInputState extends State<LocationInput> {
//   PlaceLocation? _pickedLocation;
//   var _isGettingLocation = false;

//   String get locationImage {
//     if (_pickedLocation == null) {
//       return '';
//     }
//     final lat = _pickedLocation!.latitude;
//     final lng = _pickedLocation!.longitud;
//     return 'https://maps.googleapis.com/maps/api/staticmap?center$lat,$lng=,CA&zoom=14&size=400x400&key=YOUR_API_KEY&signature=YOUR_SIGNATURE';
//   }

//   Future<void> _savePlace(double latitude, double longitud) async {
//     final url = Uri.parse(
//       'https://maps.googleapis.com/maps/api/geocode/json?latlng=$latitude,$longitud&key=YOUR_API_KEY',
//     );
//     final response = await http.get(url);

//     final resData = json.decode(
//       response.body,
//     ); //the data that is provided by our get request is in json formate so to access it we have to decode it go to it's body
//     final address =
//         resData['result'][0]['formatted_address']; //this will give as human readable address
//     setState(() {
//       _pickedLocation = PlaceLocation(
//         longitud: longitud,
//         address: address,
//         latitude: latitude,
//       );
//       _isGettingLocation = false;
//     });

//     widget.onSelectLocation(_pickedLocation!);
//   }

//   void _getCurrentLocation() async {
//     Location location = Location();

//     bool serviceEnabled;
//     PermissionStatus permissionGranted;
//     LocationData locationData;

//     serviceEnabled = await location.serviceEnabled();
//     if (!serviceEnabled) {
//       serviceEnabled = await location.requestService();
//       if (!serviceEnabled) {
//         return;
//       }
//     }

//     permissionGranted = await location.hasPermission();
//     if (permissionGranted == PermissionStatus.denied) {
//       permissionGranted = await location.requestPermission();
//       if (permissionGranted != PermissionStatus.granted) {
//         return;
//       }
//     }

//     setState(() {
//       _isGettingLocation = true;
//     });

//     locationData = await location.getLocation();
//     final lat = locationData.latitude;
//     final lng = locationData.longitude;

//     if (lat == null && lng == null) {
//       return; //here we can also show error
//     }

//     _savePlace(lat!, lng!);

//     print(locationData.latitude);
//     print(locationData.longitude);
//   }

//   void _selectOnMap() async {
//     final pickedLocation = await Navigator.of(
//       context,
//     ).push<LatLng>(MaterialPageRoute(builder: (context) => MapScreen()));

//     if (pickedLocation == null) {
//       return;
//     }

//     _savePlace(pickedLocation.latitude, pickedLocation.longitude);
//   }

//   @override
//   Widget build(BuildContext context) {
//     Widget previewContent = Text(
//       'No location choosen',
//       textAlign: TextAlign.center,
//       style: Theme.of(context).textTheme.bodyLarge!.copyWith(
//         color: Theme.of(context).colorScheme.onSurface,
//       ),
//     );

//     if (_pickedLocation != null) {
//       previewContent = Image.network(
//         locationImage,
//         fit: BoxFit.cover,
//         height: double.infinity,
//         width: double.infinity,
//       );
//     }

//     if (_isGettingLocation) {
//       previewContent = const CircularProgressIndicator();
//     }

//     return Column(
//       children: [
//         Container(
//           alignment: Alignment.center,
//           width: double.infinity,
//           height: 17,
//           decoration: BoxDecoration(
//             border: Border.all(
//               width: 1,
//               color: Theme.of(
//                 context,
//               ).colorScheme.primary.withValues(alpha: 0.2),
//             ),
//           ),
//           child:
//               previewContent, //_isGettingLocation ? const CircularProgressIndicator() : text........
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             TextButton.icon(
//               onPressed: _getCurrentLocation,
//               icon: const Icon(Icons.location_on),
//               label: const Text('Get current Location'),
//             ),
//             TextButton.icon(
//               onPressed: _selectOnMap,
//               label: const Text('Select on Map'),
//               icon: const Icon(Icons.map),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

import 'package:favorite_places/models/place.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

// class MapScreen extends StatefulWidget {
//   const MapScreen({
//     super.key,
//     this.location = const PlaceLocation(
//       longitud: 37.422,
//       address: '',
//       latitude: -122.084,
//     ),
//     this.isSelecting = true,
//   });

//   final PlaceLocation location;
//   final bool isSelecting;
//   @override
//   State<StatefulWidget> createState() {
//     return MapScreenState();
//   }
// }

// class MapScreenState extends State<MapScreen> {
//   LatLng? _pickedLocation;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           widget.isSelecting ? 'Pick Your location' : 'Your location',
//         ),
//         actions: [
//           if (widget.isSelecting)
//             IconButton(
//               onPressed: () {
//                 Navigator.of(context).pop(_pickedLocation);
//               },
//               icon: Icon(Icons.save),
//             ),
//         ],
//       ),

//       body: GoogleMap(
//         onTap: !widget.isSelecting
//             ? null
//             : (position) {
//                 setState(() {
//                   _pickedLocation = position;
//                 });
//               },
//         initialCameraPosition: CameraPosition(
//           target: LatLng(widget.location.latitude, widget.location.longitud),
//           zoom: 16,
//         ),
//         markers: (_pickedLocation == null && widget.isSelecting)
//             ? {}
//             : {
//                 Marker(
//                   markerId: const MarkerId('m1'),
//                   position:
//                       // _pickedLocation != null ? _pickedLocation!
//                       _pickedLocation ??
//                       // :
//                       LatLng(
//                         widget.location.latitude,
//                         widget.location.longitud,
//                       ),
//                 ),
//               },
//       ),
//     );
//   }
// }

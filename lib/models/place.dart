import 'dart:io';

import 'package:uuid/uuid.dart';

const uuid = Uuid();

// class PlaceLocation {
//   const PlaceLocation({
//     required this.longitud,
//     required this.address,
//     required this.latitude,
//   });
//   final double latitude;
//   final double longitud;
//   final String address;
// }

class Place {
  Place({
    required this.title,
    required this.image,
    // required this.location,
    String? id,
  }) : id = id ?? uuid.v4();

  final String id, title;
  final File image;
  // final PlaceLocation location;
}

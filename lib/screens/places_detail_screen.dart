import 'package:favorite_places/models/place.dart';
import 'package:favorite_places/screens/map.dart';
import 'package:flutter/material.dart';

class PlacesDetailScreen extends StatelessWidget {
  const PlacesDetailScreen({super.key, required this.place});

  final Place place;

  // String get locationImage {
  //   //this will give as our location on a map,our selected location will be seen at the preview content

  //   final lat = place.location.latitude;
  //   final lng = place.location.longitud;
  //   return 'https://maps.googleapis.com/maps/api/staticmap?center$lat,$lng=,CA&zoom=14&size=400x400&key=YOUR_API_KEY&signature=YOUR_SIGNATURE';
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          place.title,
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Theme.of(context).colorScheme.primaryFixed,
          ),
        ),
      ),
      body: Stack(
        children: [
          Image.file(
            place.image,
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Column(
              children: [
                GestureDetector(
                  onTap: () {
                    // Navigator.of(context).push(
                    //   MaterialPageRoute(
                    //     builder: (context) =>
                    //     MapScreen(
                    //       // location: place.location,
                    //       isSelecting: false,
                    //     ),
                    //   ),
                    // );
                  },
                  child: CircleAvatar(
                    radius: 70,
                    // backgroundImage: NetworkImage(locationImage),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.transparent, Colors.black54],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Text(
                    'location address',
                    // place.location.address,
                    // textAlign: TextAlign.center,
                    //   style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    //     color: Theme.of(context).colorScheme.onSurface,
                    //   ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

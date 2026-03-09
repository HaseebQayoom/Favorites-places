import 'dart:io';

import 'package:favorite_places/database/sql.dart';
import 'package:favorite_places/models/place.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:path_provider/path_provider.dart' as syspath;
import 'package:path/path.dart' as path;

class UserPlacesNotifier extends StateNotifier<List<Place>> {
  UserPlacesNotifier() : super(const []);

  Future<List<Place>> loadPlaces() async {
    final db = await Sql.getDataBase();
    final dbTable = await db.query('user_places');
    final data = dbTable
        .map(
          (row) => Place(
            id: row['id'] as String,
            title: row['title'] as String,
            image: File(row['image'] as String),
            // location: PlaceLocation(
            //   longitud: row['lng'] as double,
            //   address: row['address'] as String,
            //   latitude: row['lat'] as double,
            // ),
          ),
        )
        .toList();

    state = data;
    return data;
  }

  void addPlace(
    String title,
    File image,
    // PlaceLocation location
  ) async {
    final appDir = await syspath.getApplicationDocumentsDirectory();
    final fileName = path.basename(
      image.path,
    ); //this will give us the image type or the last segment of that path
    final copiedImage = await image.copy(
      '${appDir.path}/$fileName',
    ); //the image is copied to the new path in local storage.

    final newPlace = Place(
      title: title,
      image: copiedImage,
      // location: location,
    );

    final db = await Sql.getDataBase();

    db.insert('user_places', {
      'id': newPlace.id,
      'title': newPlace.title,
      'image': newPlace.image,
      // 'lat': newPlace.location.latitude,
      // 'lng': newPlace.location.longitud,
      // 'address': newPlace.location,
    });

    state = [newPlace, ...state];
  }
}

final userPlacesProvider =
    StateNotifierProvider<UserPlacesNotifier, List<Place>>(
      (ref) => UserPlacesNotifier(),
    );

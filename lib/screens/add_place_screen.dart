import 'dart:io';

import 'package:favorite_places/models/place.dart';
import 'package:favorite_places/providers/user_places_provider.dart';
import 'package:favorite_places/widgets/image_input.dart';
import 'package:favorite_places/widgets/location_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddPlaceScreen extends ConsumerStatefulWidget {
  const AddPlaceScreen({super.key});

  @override
  ConsumerState<AddPlaceScreen> createState() {
    return _AddPlaceScreenState();
  }
}

class _AddPlaceScreenState extends ConsumerState<AddPlaceScreen> {
  final _titleController = TextEditingController();
  File? _selectedImage;
  // PlaceLocation? _selectedLocation;

  void _savedPlace() {
    final enteredTitle = _titleController.text;

    if (enteredTitle.isEmpty || _selectedImage == null
    // || _selectedLocation == null
    ) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Invalid input'),
          content: const Text('Please make sure you entered a title.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(ctx),
              child: const Text('Okay'),
            ),
          ],
        ),
      );
      return;
    }
    ref
        .read(userPlacesProvider.notifier)
        .addPlace(
          enteredTitle,
          _selectedImage!,
          //  _selectedLocation!
        );
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add new Places')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(labelText: 'Title'),

              controller:
                  _titleController, //onChanged can also be used for manully changing it with the help of changing of variable.
            ),
            const SizedBox(height: 16),
            ImageInput(
              onPickedImage: (File image) {
                _selectedImage = image;
              },
            ),
            const SizedBox(height: 16),
            // LocationInput(
            //   onSelectLocation: (location) {
            //     // _selectedLocation = location;
            //   },
            // ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _savedPlace,
              icon: const Icon(Icons.add),
              label: const Text('Add place'),
            ),
          ],
        ),
      ),
    );
  }
}

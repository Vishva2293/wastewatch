import 'dart:io';
import 'package:flutter/material.dart';
//import 'package:image_picker/image_picker.dart';

import '../Utils/ai_service.dart';
import '../Utils/firestore_service.dart';
import '../custom/custom_dialog.dart';

class WasteScanScreen extends StatefulWidget {
  const WasteScanScreen({super.key});

  @override
  State<WasteScanScreen> createState() => _WasteScanScreenState();
}

class _WasteScanScreenState extends State<WasteScanScreen> {
  File? _image;
  String _category = '';
  /*  final AIService _aiService = AIService();
  final FirestoreService _firestoreService = FirestoreService();*/

  /* Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() => _image = File(pickedFile.path));
      */ /*final category = await _aiService.classifyWaste(_image!);
      //final abc= await _aiService.getWasteCategory(_image!);
      print("category is $category");
      setState(() => _category = category);
      // Log to Firestore (dummy userId)
      await _firestoreService.logWaste('user123', {'category': category, 'timestamp': DateTime.now()});*/ /*
      //CustomDialog.show(context, title: 'Waste Scanned', message: 'Category: $category');
      CustomDialog.show(context, title: 'Waste Scanned', message: 'Category:');

    }
  }*/

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _image != null
              ? Image.file(_image!, height: 200)
              : const Icon(Icons.camera_alt, size: 100, color: Colors.grey),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: (){},//_pickImage,
            child: const Text('Scan Waste'),
          ),
          if (_category.isNotEmpty)
            Text('Category: $_category', style: const TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}

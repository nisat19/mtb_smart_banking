import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/views/auth/ImagePickerService.dart';

class ImagePickerExample extends StatefulWidget {
  @override
  _ImagePickerExampleState createState() => _ImagePickerExampleState();
}

class _ImagePickerExampleState extends State<ImagePickerExample> {
  String? _imagePath;
  final ImagePickerService _imagePickerService = ImagePickerService();

  Future<void> _pickImage(String sourceType) async {
    String? imagePath = await _imagePickerService.pickImage(sourceType);
    setState(() {
      _imagePath = imagePath;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Image Picker Example"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _imagePath != null
              ? Image.file(File(_imagePath!))
              : Text("No image selected"),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => _pickImage('camera'),
            child: Text("Pick from Camera"),
          ),
          ElevatedButton(
            onPressed: () => _pickImage('gallery'),
            child: Text("Pick from Gallery"),
          ),
        ],
      ),
    );
  }
}

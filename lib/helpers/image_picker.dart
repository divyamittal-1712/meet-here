import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

Future<void> showCommonImagePicker({
  required BuildContext context,
  required Future<void> Function(ImageSource source) onImagePicked,
}) async {
  // Ask for permissions before showing modal
  bool hasPermission = await _checkAndRequestPermissions();
  if (!hasPermission) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Camera or gallery permission denied")),
    );
    return;
  }

  final ImageSource? source = await showModalBottomSheet<ImageSource>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (context) => SizedBox(
      height: 200,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "Select Image",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.camera_alt),
            title: const Text("Take Photo"),
            onTap: () => Navigator.pop(context, ImageSource.camera),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: const Text("Choose from Gallery"),
            onTap: () => Navigator.pop(context, ImageSource.gallery),
          ),
        ],
      ),
    ),
  );

  if (source != null) {
    await onImagePicked(source); // call the callback with the chosen source
  }
}

Future<bool> _checkAndRequestPermissions() async {
  final cameraStatus = await Permission.camera.request();
  final storageStatus = await Permission.photos.request();

  return cameraStatus.isGranted && storageStatus.isGranted;
}

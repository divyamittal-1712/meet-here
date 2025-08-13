import 'dart:io';
import 'package:aws_s3_upload/aws_s3_upload.dart';
import 'package:base_flutter/ui/common/loader_helper.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'mixin/auth_mixin.dart';

Future<String?> s3UploadFile(File file, String folderPath) async {
  print("fileName $file");
  try {
    final aws = await AuthMixin.getAWSData();
    print("aws $aws");
    if (aws == null) {
      print('AWS credentials not available');
      return null;
    }
    String fileName = p.basename(file.path);
    String bucket = aws.bucketName ?? '';
    final uploadedUrl = await AwsS3.uploadFile(
      accessKey: aws.bucketKey ?? '',
      secretKey: aws.bucketSecretKey ?? '',
      region: aws.region ?? '',
      bucket: bucket,
      file: file,
      destDir: folderPath,
      filename: fileName,
    );
    // final correctedUrl =
    //     'https://$bucket.s3.amazonaws.com/$folderPath/$fileName';
    print("uploadFile $uploadedUrl");
    // print("fileNAme $correctedUrl");
    if (uploadedUrl == null) return  'Upload failed';
    return uploadedUrl;
  } catch (e) {
    print('Upload failed: $e');
    return null;
  }
}

/// Picks image from camera/gallery OR file from storage
Future<PlatformFile?> pickFile({ImageSource? imageSource, bool allowAnyFile = false}) async {
  try {
    if (allowAnyFile) {
      FilePickerResult? result = await FilePicker.platform.pickFiles();
      if (result != null && result.files.isNotEmpty) {
        return result.files.first;
      }
    } else {
      final picker = ImagePicker();
      final XFile? pickedFile = await picker.pickImage(source: imageSource ?? ImageSource.gallery);
      if (pickedFile != null) {
        final file = File(pickedFile.path);
        return PlatformFile(
          name: pickedFile.name,
          size: await file.length(),
          path: pickedFile.path,
          bytes: await file.readAsBytes(),
        );
      }
    }
  } catch (e) {
    debugPrint("File picking failed: $e");
  }
  return null;
}

/// Full flow: pick -> upload -> return URL
Future<String?> pickAndUploadFile({
  ImageSource? imageSource,
  bool allowAnyFile = false,
  Function(String url)? onUploaded,
}) async {
  final pickedFile = await pickFile(imageSource: imageSource, allowAnyFile: allowAnyFile);
  if (pickedFile == null) {
    debugPrint("No file selected");
    return null;
  }

  final url = await s3UploadFile(File(pickedFile.path!),"");
  if (url != null && onUploaded != null) {
    onUploaded(url);
  }
  return url;
}



class ImageUploadHelper {
  static final ImagePicker _picker = ImagePicker();

  /// Pick an image from [source], upload to S3 under [folderPath],
  /// and return the uploaded URL (or null if failed)
  static Future<String?> pickAndUploadImage({
    required ImageSource source,
    required String folderPath,
    void Function(String url)? onSuccess,
    void Function(String error)? onError,
  }) async {
    try {
      // 1. Pick the image
      final XFile? pickedFile = await _picker.pickImage(source: source);
      if (pickedFile == null) {
        debugPrint("User cancelled image selection");
        return null;
      }

      final file = File(pickedFile.path);

      // 2. Get AWS credentials
      final aws = await AuthMixin.getAWSData();
      if (aws == null) {
        onError?.call("AWS credentials not available");
        return null;
      }

      // 3. Upload to S3
      String fileName = p.basename(file.path);
      String bucket = aws.bucketName ?? '';

      final uploadedUrl = await AwsS3.uploadFile(
        accessKey: aws.bucketKey ?? '',
        secretKey: aws.bucketSecretKey ?? '',
        region: aws.region ?? '',
        bucket: bucket,
        file: file,
        destDir: folderPath,
        filename: fileName,
      );

      if (uploadedUrl == null) {
        onError?.call("Upload failed");
        return null;
      }

      onSuccess?.call(uploadedUrl);
      return uploadedUrl;
    } catch (e, stack) {
      debugPrint("Image upload failed: $e\n$stack");
      onError?.call("Image upload failed. Please try again.");
      return null;
    }
  }
}

class S3Uploader {
  Future<String?> pickAndUploadImage({
    required BuildContext context,
    required String folderPath,
  }) async {
    try {
      // Show loader
      LoadingHelper.showLoading(context);

      // Pick image from camera/gallery
      final pickedFile = await ImagePicker().pickImage(
        source: await _selectSource(context),
        imageQuality: 80,
      );

      if (pickedFile == null) {
        LoadingHelper.hideLoading();
        return null;
      }

      File file = File(pickedFile.path);

      // Upload to S3
      final url = await s3UploadFile(file, folderPath);

      LoadingHelper.hideLoading();
      return url;
    } catch (e) {
      LoadingHelper.hideLoading();
      print("Error in pickAndUploadImage: $e");
      return null;
    }
  }

  Future<ImageSource> _selectSource(BuildContext context) async {
    return await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (ctx) => Wrap(
        children: [
          ListTile(
            leading: Icon(Icons.camera_alt),
            title: Text("Camera"),
            onTap: () => Navigator.pop(ctx, ImageSource.camera),
          ),
          ListTile(
            leading: Icon(Icons.photo_library),
            title: Text("Gallery"),
            onTap: () => Navigator.pop(ctx, ImageSource.gallery),
          ),
        ],
      ),
    ) ??
        ImageSource.gallery;
  }
}


// class S3Uploader {
//   final ImagePicker _picker = ImagePicker();
//
//   Future<String?> pickAndUploadImage({
//     required BuildContext context,
//     required String folderPath,
//   }) async {
//     // Step 1: Choose source
//     final ImageSource? source = await _chooseImageSource(context);
//     if (source == null) return null;
//
//     // Step 2: Pick image
//     final XFile? pickedFile = await _picker.pickImage(source: source);
//     if (pickedFile == null) {
//       debugPrint("User cancelled image selection");
//       return null;
//     }
//
//     File file = File(pickedFile.path);
//
//     // Step 3: Show loader
//     _showLoader(context);
//
//     // Step 4: Upload to S3
//     try {
//       final uploadedUrl = await _uploadToS3(file, folderPath);
//       Navigator.of(context).pop(); // Hide loader
//       return uploadedUrl;
//     } catch (e) {
//       Navigator.of(context).pop(); // Hide loader
//       debugPrint("Upload failed: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Upload failed: $e")),
//       );
//       return null;
//     }
//   }
//
//   Future<ImageSource?> _chooseImageSource(BuildContext context) async {
//     return await showModalBottomSheet<ImageSource>(
//       context: context,
//       builder: (ctx) => SafeArea(
//         child: Wrap(
//           children: [
//             ListTile(
//               leading: Icon(Icons.camera_alt),
//               title: Text("Camera"),
//               onTap: () => Navigator.pop(ctx, ImageSource.camera),
//             ),
//             ListTile(
//               leading: Icon(Icons.photo),
//               title: Text("Gallery"),
//               onTap: () => Navigator.pop(ctx, ImageSource.gallery),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   void _showLoader(BuildContext context) {
//     showDialog(
//       barrierDismissible: false,
//       context: context,
//       builder: (_) => Center(child: CircularProgressIndicator()),
//     );
//   }
//
//   Future<String?> _uploadToS3(File file, String folderPath) async {
//     final aws = await AuthMixin.getAWSData(); // Your AWS credentials getter
//     if (aws == null) throw Exception("AWS credentials not found");
//
//     String fileName = p.basename(file.path);
//     String bucket = aws.bucketName ?? '';
//
//     final uploadedUrl = await AwsS3.uploadFile(
//       accessKey: aws.bucketKey ?? '',
//       secretKey: aws.bucketSecretKey ?? '',
//       region: aws.region ?? '',
//       bucket: bucket,
//       file: file,
//       destDir: folderPath,
//       filename: fileName,
//     );
//
//     if (uploadedUrl == null) throw Exception("Upload failed");
//     return uploadedUrl;
//   }
// }



class S3Uploader2 {
  final ImagePicker _picker = ImagePicker();

  /// Main method to open picker and upload to S3
  Future<String?> pickAndUploadImage({
    required BuildContext context,
    required String folderPath,
  }) async {
    try {
      // Ask for permissions
      // if (!await _checkAndRequestPermissions()) {
      //   ScaffoldMessenger.of(context).showSnackBar(
      //     const SnackBar(content: Text("Camera or gallery permission denied")),
      //   );
      //   return null;
      // }

      // Select source
      final source = await _selectSource(context);
      if (source == null) return null;

      // Pick image
      final pickedFile = await _picker.pickImage(
        source: source,
        imageQuality: 80,
      );
      if (pickedFile == null) return null;

      final file = File(pickedFile.path);

      // Show loader
      LoadingHelper.showLoading(context);

      // Upload to S3
      final url = await s3UploadFile(file, folderPath);

      // Hide loader
      LoadingHelper.hideLoading();

      return url;
    } catch (e) {
      LoadingHelper.hideLoading();
      debugPrint("Error in pickAndUploadImage: $e");
      return null;
    }
  }

  /// Show bottom sheet to choose source
  Future<ImageSource?> _selectSource(BuildContext context) async {
    return await showModalBottomSheet<ImageSource>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SizedBox(
        height: 230,
        child: Column(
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
              title: const Text("Camera"),
              onTap: () => Navigator.pop(ctx, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text("Gallery"),
              onTap: () => Navigator.pop(ctx, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
  }

  // /// Ask for permissions
  // Future<bool> _checkAndRequestPermissions() async {
  //   final cameraStatus = await Permission.camera.request();
  //
  //   if (Platform.isAndroid) {
  //     if (Platform.version.compareTo("13") >= 0) {
  //       final photosStatus = await Permission.photos.request();
  //       return cameraStatus.isGranted && photosStatus.isGranted;
  //     } else {
  //       final storageStatus = await Permission.storage.request();
  //       return cameraStatus.isGranted && storageStatus.isGranted;
  //     }
  //   } else if (Platform.isIOS) {
  //     final photosStatus = await Permission.photos.request();
  //     return cameraStatus.isGranted && photosStatus.isGranted;
  //   }
  //   return false;
  // }
}

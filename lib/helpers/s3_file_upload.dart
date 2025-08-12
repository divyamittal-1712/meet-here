import 'dart:io';
import 'package:aws_s3_upload/aws_s3_upload.dart';
import 'package:path/path.dart' as p;
import 'mixin/auth_mixin.dart';

Future<String?> s3UploadFile(File file, String folderPath) async {
  try {
    final aws = await AuthMixin.getAWSData();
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
import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/ui/venue_scanner/navigator/venue_scanner_navigator.dart';
import 'package:flutter/cupertino.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';

class VenueScannerViewModel extends BaseViewModel<VenueScannerNavigator>{

  Future<void> checkCameraPermission() async {
    var status = await Permission.camera.status;
    if (!status.isGranted) {
      await Permission.camera.request();
    }
  }

  String? scannedData;
  bool _shouldNavigate = false;

  void onDetect(BarcodeCapture barcode) {
    final String? code = barcode.barcodes.first.rawValue;
    if (code != null && scannedData == null) {
      scannedData = code;
      _shouldNavigate = true;
      print("scannerData $scannedData");
      notifyListeners();
    }
  }

  bool get shouldNavigate => _shouldNavigate;

  void resetNavigationFlag() {
    _shouldNavigate = false;
    notifyListeners();
  }
}
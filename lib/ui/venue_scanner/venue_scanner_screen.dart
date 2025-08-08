import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/venue_details/venue_detail_screen.dart';
import 'package:base_flutter/ui/venue_scanner/navigator/venue_scanner_navigator.dart';
import 'package:base_flutter/ui/venue_scanner/vm/venue_scanner_view_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';

class VenueScannerScreen extends StatefulWidget {
  const VenueScannerScreen({super.key});

  @override
  State<VenueScannerScreen> createState() => _VenueScannerScreenState();
}

class _VenueScannerScreenState
    extends BaseState<VenueScannerScreen, VenueScannerViewModel>
    implements VenueScannerNavigator {
  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  late final MobileScannerController controller;

  @override
  void initState() {
    super.initState();
    viewModel.checkCameraPermission();
    controller = MobileScannerController(
      facing: CameraFacing.back,
      detectionSpeed: DetectionSpeed.normal,
      returnImage: false,
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

  @override
  Widget buildBody() {
    return Scaffold(
      body: Consumer<VenueScannerViewModel>(
        builder: (context, viewModel, _) {
          if (viewModel.shouldNavigate) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              final uri = Uri.tryParse(viewModel.scannedData!);
              if (uri != null && uri.queryParameters.containsKey('venue_id')) {
                final venueId = uri.queryParameters['venue_id'];
                print('Extracted venue_id: $venueId');
                Navigator.pop(context); // Close scanner
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) {
                    return VenueDetailScreen(
                      venueId: venueId,
                      checkIn: true,
                    );
                  }),
                );
                viewModel.resetNavigationFlag(); // Prevent multiple navigations
              }
            });
          }

          return Stack(
            children: [
              MobileScanner(
                controller: controller,
                onDetect: viewModel.onDetect,
              ),
              if (viewModel.scannedData != null)
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.all(20),
                    color: Colors.black54,
                    child: Text(
                      'Scanned: ${viewModel.scannedData}',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.toggleTorch();
        },
        child: const Icon(Icons.flash_on),
      ),
    );
  }

  @override
  getNavigator() {
    return this;
  }

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.venueScanner;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    return Future.value(true);
  }
}

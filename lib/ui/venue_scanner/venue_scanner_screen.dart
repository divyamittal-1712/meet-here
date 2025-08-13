import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/venue_details/venue_detail_screen.dart';
import 'package:base_flutter/ui/venue_scanner/navigator/venue_scanner_navigator.dart';
import 'package:base_flutter/ui/venue_scanner/vm/venue_scanner_view_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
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
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg")),
                          IconButton(
                            icon: const Icon(Icons.flash_on, color: Colors.white),
                            onPressed: () => controller.toggleTorch(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "Scan Venue QR Code",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Align the code within the frame to check in at this venue.\nAllow location access if prompted.",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

              /// Bottom button + footer
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 40),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text("Place QR code inside frame"),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        "Scan Venue QR Code only, to Check In!",
                        style: TextStyle(
                          color: Colors.purpleAccent,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },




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

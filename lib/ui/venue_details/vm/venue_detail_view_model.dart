import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/ui/venue_details/navigator/venue_detail_navigator.dart';

class VenueDetailViewModel extends BaseViewModel<VenueDetailNavigator>{
  VenueDetail? _venueDetail;

  VenueDetail? get venueDetail => _venueDetail;

  void loadVenueDetails() {
    // Replace this with API or DB data
    _venueDetail = VenueDetail(
      name: "The Urban Loft",
      address: "123 Main St, Midtown",
      distance: "13 miles away",
      images: [
        'assets/images/img1.png',
        'assets/images/img1.png',
        'assets/images/img1.png',
      ],
      description: "Urban Loft party & chill lounge",
      checkInCount: 57,
      recentCheckIns: 23,
      userAvatars: [
        'assets/images/img1.png',
        'assets/images/img1.png',
        'assets/images/img1.png',
      ],
    );
    notifyListeners();
  }
}

class VenueDetail {
  final String name;
  final String address;
  final String distance;
  final List<String> images;
  final String description;
  final int checkInCount;
  final int recentCheckIns;
  final List<String> userAvatars;

  VenueDetail({
    required this.name,
    required this.address,
    required this.distance,
    required this.images,
    required this.description,
    required this.checkInCount,
    required this.recentCheckIns,
    required this.userAvatars,
  });
}
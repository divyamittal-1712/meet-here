import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/ui/venue_list/navigator/venue_list_navigator.dart';

class VenueListViewModel extends BaseViewModel<VenueListNavigator>{
  final List<Venue> _venues = [
    Venue(name: 'The Urban Loft Studio', imageUrl: 'assets/images/img1.png', checkInCount: 57, distance: '4 miles away'),
    Venue(name: 'HARBER AND SONS', imageUrl: 'assets/images/img1.png', checkInCount: 0, distance: '0.7 miles away'),
    Venue(name: 'Parkside Lounge', imageUrl: 'assets/images/img1.png', checkInCount: 2, distance: '13 miles away'),
    Venue(name: 'Sky High', imageUrl: 'assets/images/img1.png', checkInCount: 2, distance: 'Sec 49, Manhattan Rd'),
  ];

  List<Venue> get venues => _venues;
}

class Venue {
  final String name;
  final String imageUrl;
  final int checkInCount;
  final String distance;

  Venue({
    required this.name,
    required this.imageUrl,
    required this.checkInCount,
    required this.distance,
  });
}
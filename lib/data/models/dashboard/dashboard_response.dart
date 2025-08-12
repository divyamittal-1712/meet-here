class DashboardResponse {
  int? venueCount;
  List<VenueList>? venueList;

  DashboardResponse({this.venueCount, this.venueList});

  DashboardResponse.fromJson(Map<String, dynamic> json) {
    venueCount = json['venue_count'];
    if (json['venue_list'] != null) {
      venueList = <VenueList>[];
      json['venue_list'].forEach((v) {
        venueList!.add(new VenueList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['venue_count'] = this.venueCount;
    if (this.venueList != null) {
      data['venue_list'] = this.venueList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class VenueList {
  int? id;
  String? venueName;
  String? address;
  String? city;
  String? zipCode;
  double? latitude;
  double? longitude;
  double? radius;
  String? qrCode;
  double? distanceInMeter;
  int? totalCheckedInUsers;
  int? totalCheckedInUsersLastHour;
  List<String>? images;
  double? distanceInMiles;

  VenueList(
      {this.id,
        this.venueName,
        this.address,
        this.city,
        this.zipCode,
        this.latitude,
        this.longitude,
        this.radius,
        this.qrCode,
        this.distanceInMeter,
        this.totalCheckedInUsers,
        this.totalCheckedInUsersLastHour,
        this.images,
        this.distanceInMiles});

  VenueList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    venueName = json['venue_name'];
    address = json['address'];
    city = json['city'];
    zipCode = json['zip_code'];
    latitude= double.tryParse(json['latitude'] ?? '0') ?? 0.0;
    longitude= double.tryParse(json['longitude'] ?? '0') ?? 0.0;
    radius= (json['radius'] ?? 0).toDouble();
    qrCode = json['qr_code'];
    distanceInMeter = json['distance_in_meter'];
    totalCheckedInUsers = json['total_checked_in_users'];
    totalCheckedInUsersLastHour = json['total_checked_in_users_last_hour'];
    images = json['images'].cast<String>();
    distanceInMiles = json['distance_in_miles'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['venue_name'] = this.venueName;
    data['address'] = this.address;
    data['city'] = this.city;
    data['zip_code'] = this.zipCode;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['radius'] = this.radius;
    data['qr_code'] = this.qrCode;
    data['distance_in_meter'] = this.distanceInMeter;
    data['total_checked_in_users'] = this.totalCheckedInUsers;
    data['total_checked_in_users_last_hour'] = this.totalCheckedInUsersLastHour;
    data['images'] = this.images;
    data['distance_in_miles'] = this.distanceInMiles;
    return data;
  }
}
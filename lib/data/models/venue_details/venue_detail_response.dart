class VenueDetailResponse {
  bool? connectionStarted;
  bool? userCheckedIn;
  VenueDetail? venueDetail;

  VenueDetailResponse(
      {this.connectionStarted, this.userCheckedIn, this.venueDetail});

  VenueDetailResponse.fromJson(Map<String, dynamic> json) {
    connectionStarted = json['connection_started'];
    userCheckedIn = json['user_checked_in'];
    venueDetail = json['venueDetail'] != null
        ? new VenueDetail.fromJson(json['venueDetail'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['connection_started'] = this.connectionStarted;
    data['user_checked_in'] = this.userCheckedIn;
    if (this.venueDetail != null) {
      data['venueDetail'] = this.venueDetail!.toJson();
    }
    return data;
  }
}

class VenueDetail {
  int? id;
  String? venueName;
  String? address;
  String? city;
  String? zipCode;
  String? latitude;
  String? longitude;
  int? radius;
  String? qrCode;
  int? totalCheckedInUsers;
  int? totalCheckedInUsersLastHour;
  List<String>? images;
  List<CheckedInUsers>? checkedInUsers;

  VenueDetail(
      {this.id,
        this.venueName,
        this.address,
        this.city,
        this.zipCode,
        this.latitude,
        this.longitude,
        this.radius,
        this.qrCode,
        this.totalCheckedInUsers,
        this.totalCheckedInUsersLastHour,
        this.images,
        this.checkedInUsers});

  VenueDetail.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    venueName = json['venue_name'];
    address = json['address'];
    city = json['city'];
    zipCode = json['zip_code'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    radius = json['radius'];
    qrCode = json['qr_code'];
    totalCheckedInUsers = json['total_checked_in_users'];
    totalCheckedInUsersLastHour = json['total_checked_in_users_last_hour'];
    images = json['images'].cast<String>();
    if (json['checked_in_users'] != null) {
      checkedInUsers = <CheckedInUsers>[];
      json['checked_in_users'].forEach((v) {
        checkedInUsers!.add(new CheckedInUsers.fromJson(v));
      });
    }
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
    data['total_checked_in_users'] = this.totalCheckedInUsers;
    data['total_checked_in_users_last_hour'] = this.totalCheckedInUsersLastHour;
    data['images'] = this.images;
    if (this.checkedInUsers != null) {
      data['checked_in_users'] =
          this.checkedInUsers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CheckedInUsers {
  int? id;
  String? firstName;
  String? lastName;
  String? profileImage;

  CheckedInUsers({this.id, this.firstName, this.lastName, this.profileImage});

  CheckedInUsers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    profileImage = json['profile_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['profile_image'] = this.profileImage;
    return data;
  }
}
class UserCheckInOutRequest {
  String? venueId;
  int? type;

  UserCheckInOutRequest({this.venueId, this.type});

  UserCheckInOutRequest.fromJson(Map<String, dynamic> json) {
    venueId = json['venue_id'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['venue_id'] = this.venueId;
    data['type'] = this.type;
    return data;
  }
}
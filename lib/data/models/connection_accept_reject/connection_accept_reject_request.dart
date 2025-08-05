class ConnectionAcceptRejectRequest {
  int? venueId;
  int? toUserId;
  int? swipe;

  ConnectionAcceptRejectRequest({this.venueId, this.toUserId, this.swipe});

  ConnectionAcceptRejectRequest.fromJson(Map<String, dynamic> json) {
    venueId = json['venue_id'];
    toUserId = json['to_user_id'];
    swipe = json['swipe'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['venue_id'] = this.venueId;
    data['to_user_id'] = this.toUserId;
    data['swipe'] = this.swipe;
    return data;
  }
}
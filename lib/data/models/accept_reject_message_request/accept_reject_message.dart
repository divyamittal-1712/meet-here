class AcceptRejectRequest {
  int? requestId;
  int? venueId;
  int? action; // 1 for accept, 2 for reject

  AcceptRejectRequest({this.requestId, this.venueId, this.action});

  AcceptRejectRequest.fromJson(Map<String, dynamic> json) {
    requestId = json['request_id'];
    venueId = json['venue_id'];
    action = json['action'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['request_id'] = requestId;
    data['venue_id'] = venueId;
    data['action'] = action;
    return data;
  }
}
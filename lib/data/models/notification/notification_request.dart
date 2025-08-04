class NotificationRequest {
  Data? data;

  NotificationRequest({this.data});

  NotificationRequest.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  bool? scalar;

  Data({this.scalar});

  Data.fromJson(Map<String, dynamic> json) {
    scalar = json['scalar'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['scalar'] = this.scalar;
    return data;
  }
}
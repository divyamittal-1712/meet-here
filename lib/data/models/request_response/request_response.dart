class RequestResponse {
  int? totalInteractions;
  List<Requests>? requests;

  RequestResponse({this.totalInteractions, this.requests});

  RequestResponse.fromJson(Map<String, dynamic> json) {
    totalInteractions = json['total_interactions'];
    if (json['requests'] != null) {
      requests = <Requests>[];
      json['requests'].forEach((v) {
        requests!.add(Requests.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['total_interactions'] = totalInteractions;
    if (requests != null) {
      data['requests'] = requests!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Requests {
  int? id;
  int? status;
  int? isRead;
  dynamic age; // Can be null or int
  int? userId;
  String? userName;
  String? userProfileImage; // Changed from Null? to String?

  Requests({
    this.id,
    this.status,
    this.isRead,
    this.age,
    this.userId,
    this.userName,
    this.userProfileImage
  });

  Requests.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    status = json['status'];
    isRead = json['is_read'];
    age = json['age'];
    userId = json['user_id'];
    userName = json['user_name'];
    userProfileImage = json['user_profile_image']; // Now can handle string URLs
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['status'] = status;
    data['is_read'] = isRead;
    data['age'] = age;
    data['user_id'] = userId;
    data['user_name'] = userName;
    data['user_profile_image'] = userProfileImage;
    return data;
  }
}
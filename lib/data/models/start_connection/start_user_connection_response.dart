class StartUserConnectionResponse {
  bool? connectionStarted;
  List<CheckedInUsers>? checkedInUsers;

  StartUserConnectionResponse({this.connectionStarted, this.checkedInUsers});

  StartUserConnectionResponse.fromJson(Map<String, dynamic> json) {
    connectionStarted = json['connection_started'];
    if (json['checked_in_users'] != null) {
      checkedInUsers = <CheckedInUsers>[];
      json['checked_in_users'].forEach((v) {
        checkedInUsers!.add(new CheckedInUsers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['connection_started'] = this.connectionStarted;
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
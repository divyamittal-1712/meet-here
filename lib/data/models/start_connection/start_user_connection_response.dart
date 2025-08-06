class StartUserConnectionResponse {
  bool? connectionStarted;
  String? venueName;
  List<CheckedInUsers>? checkedInUsers;

  StartUserConnectionResponse(
      {this.connectionStarted, this.venueName, this.checkedInUsers});

  StartUserConnectionResponse.fromJson(Map<String, dynamic> json) {
    connectionStarted = json['connection_started'];
    venueName = json['venue_name'];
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
    data['venue_name'] = this.venueName;
    if (this.checkedInUsers != null) {
      data['checked_in_users'] =
          this.checkedInUsers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CheckedInUsers {
  int? id;
  int? age;
  String? shortBio;
  String? promptsCategory;
  String? promptsCategoryIcon;
  String? firstName;
  String? lastName;
  String? profileImage;
  String? showConnectionImage;

  CheckedInUsers(
      {this.id,
        this.age,
        this.shortBio,
        this.promptsCategory,
        this.promptsCategoryIcon,
        this.firstName,
        this.lastName,
        this.profileImage,
        this.showConnectionImage});

  CheckedInUsers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    age = json['age'];
    shortBio = json['short_bio'];
    promptsCategory = json['prompts_category'];
    promptsCategoryIcon = json['prompts_category_icon'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    profileImage = json['profile_image'];
    showConnectionImage = json['show_connection_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['age'] = this.age;
    data['short_bio'] = this.shortBio;
    data['prompts_category'] = this.promptsCategory;
    data['prompts_category_icon'] = this.promptsCategoryIcon;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['profile_image'] = this.profileImage;
    data['show_connection_image'] = this.showConnectionImage;
    return data;
  }
}
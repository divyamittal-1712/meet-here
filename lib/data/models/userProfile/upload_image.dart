class UploadProfileRequest {
  String? profileImage;

  UploadProfileRequest({this.profileImage});

  UploadProfileRequest.fromJson(Map<String, dynamic> json) {
    profileImage = json['profileImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['profileImage'] = this.profileImage;
    return data;
  }
}

class UploadProfileResponse {
  String? updatedProfile;

  UploadProfileResponse({this.updatedProfile});

  UploadProfileResponse.fromJson(Map<String, dynamic> json) {
    updatedProfile = json['updated_profile'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['updated_profile'] = this.updatedProfile;
    return data;
  }
}
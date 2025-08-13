class UserProfileRequest {
  String? firstName;
  String? lastName;
  String? profileImage;
  String? showConnectionImage;
  String? kycFile;
  String? age;
  int? promtCat;
  String? shortBio;
  String? gender;

  UserProfileRequest(
      {this.firstName,
        this.lastName,
        this.profileImage,
        this.showConnectionImage,
        this.kycFile,
        this.age,
        this.promtCat,
        this.shortBio,
        this.gender});

  UserProfileRequest.fromJson(Map<String, dynamic> json) {
    firstName = json['first_name'];
    lastName = json['last_name'];
    profileImage = json['profile_image'];
    showConnectionImage = json['show_connection_image'];
    kycFile = json['kyc_file'];
    age = json['age'];
    promtCat = json['promt_cat'];
    shortBio = json['short_bio'];
    gender = json['gender'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['profile_image'] = this.profileImage;
    data['show_connection_image'] = this.showConnectionImage;
    data['kyc_file'] = this.kycFile;
    data['age'] = this.age;
    data['promt_cat'] = this.promtCat;
    data['short_bio'] = this.shortBio;
    data['gender'] = this.gender;
    return data;
  }
}
class UserProfileResponse {
  String? firstName;
  String? lastName;
  int? age;
  String? gender;
  String? shortBio;
  String? profileImage;
  String? kycFile;
  int? promtCat;
  String? promtName;
  String? phoneNumber;
  String? showConnectionImage;

  UserProfileResponse(
      {this.firstName,
        this.lastName,
        this.age,
        this.gender,
        this.shortBio,
        this.profileImage,
        this.kycFile,
        this.promtCat,
        this.promtName,
        this.phoneNumber,
        this.showConnectionImage,
      });

  UserProfileResponse.fromJson(Map<String, dynamic> json) {
    firstName = json['first_name'];
    lastName = json['last_name'];
    age = json['age'];
    gender = json['gender'];
    shortBio = json['short_bio'];
    profileImage = json['profile_image'];
    kycFile = json['kyc_file'];
    promtCat = json['promt_cat'];
    promtName = json['promt_name'];
    phoneNumber = json['phone_number'];
    showConnectionImage = json['show_connection_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['age'] = this.age;
    data['gender'] = this.gender;
    data['short_bio'] = this.shortBio;
    data['profile_image'] = this.profileImage;
    data['kyc_file'] = this.kycFile;
    data['promt_cat'] = this.promtCat;
    data['promt_name'] = this.promtName;
    data['phone_number'] = this.phoneNumber;
    data['show_connection_image'] = this.showConnectionImage;
    return data;
  }
}
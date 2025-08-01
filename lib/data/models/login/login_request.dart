class LoginRequest {
  String? phoneNumber;
  String? deviceToken;
  String? deviceType;
  String? email;
  String? socialType;

  LoginRequest(
      {this.phoneNumber,
        this.deviceToken,
        this.deviceType,
        this.email,
        this.socialType});

  LoginRequest.fromJson(Map<String, dynamic> json) {
    phoneNumber = json['phone_number'];
    deviceToken = json['device_token'];
    deviceType = json['device_type'];
    email = json['email'];
    socialType = json['social_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['phone_number'] = this.phoneNumber;
    data['device_token'] = this.deviceToken;
    data['device_type'] = this.deviceType;
    data['email'] = this.email;
    data['social_type'] = this.socialType;
    return data;
  }
}
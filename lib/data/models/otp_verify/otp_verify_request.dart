class OTPVerifyRequest {
  String? phoneNumber;
  String? otp;

  OTPVerifyRequest({this.phoneNumber, this.otp});

  OTPVerifyRequest.fromJson(Map<String, dynamic> json) {
    phoneNumber = json['phone_number'];
    otp = json['otp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['phone_number'] = this.phoneNumber;
    data['otp'] = this.otp;
    return data;
  }
}

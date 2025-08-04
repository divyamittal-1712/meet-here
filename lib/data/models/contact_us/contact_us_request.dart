class ContactUsRequest {
  String? subject;
  String? message;

  ContactUsRequest(
      {this.subject,this.message});

  ContactUsRequest.fromJson(Map<String, dynamic> json) {
    // phoneNumber = json['phone_number'];
    // deviceToken = json['device_token'];
    // deviceType = json['device_type'];
    // email = json['email'];
    // socialType = json['social_type'];
    subject=json['subject'];
    message=json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    // data['phone_number'] = this.phoneNumber;
    // data['device_token'] = this.deviceToken;
    // data['device_type'] = this.deviceType;
    // data['email'] = this.email;
    // data['social_type'] = this.socialType;
    data['subject']=this.subject;
    data['message']=this.message;
    return data;
  }
}
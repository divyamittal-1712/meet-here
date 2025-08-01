class OTPVerifyResponse {
  int? userId;
  Token? token;
  Aws? aws;
  bool? profileCompleted;
  Static? static;

  OTPVerifyResponse(
      {this.userId, this.token, this.aws, this.profileCompleted, this.static});

  OTPVerifyResponse.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    token = json['token'] != null ? new Token.fromJson(json['token']) : null;
    aws = json['aws'] != null ? new Aws.fromJson(json['aws']) : null;
    profileCompleted = json['profile_completed'];
    static =
    json['static'] != null ? new Static.fromJson(json['static']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this.userId;
    if (this.token != null) {
      data['token'] = this.token!.toJson();
    }
    if (this.aws != null) {
      data['aws'] = this.aws!.toJson();
    }
    data['profile_completed'] = this.profileCompleted;
    if (this.static != null) {
      data['static'] = this.static!.toJson();
    }
    return data;
  }
}

class Token {
  String? tokenType;
  String? accessToken;

  Token({this.tokenType, this.accessToken});

  Token.fromJson(Map<String, dynamic> json) {
    tokenType = json['token_type'];
    accessToken = json['access_token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['token_type'] = this.tokenType;
    data['access_token'] = this.accessToken;
    return data;
  }
}

class Aws {
  String? bucketName;
  String? bucketSecretKey;
  String? bucketKey;
  String? region;

  Aws({this.bucketName, this.bucketSecretKey, this.bucketKey, this.region});

  Aws.fromJson(Map<String, dynamic> json) {
    bucketName = json['bucketName'];
    bucketSecretKey = json['bucketSecretKey'];
    bucketKey = json['bucketKey'];
    region = json['region'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bucketName'] = this.bucketName;
    data['bucketSecretKey'] = this.bucketSecretKey;
    data['bucketKey'] = this.bucketKey;
    data['region'] = this.region;
    return data;
  }
}

class Static {
  String? privacyPolicyUrl;
  String? termConditionsUrl;

  Static({this.privacyPolicyUrl, this.termConditionsUrl});

  Static.fromJson(Map<String, dynamic> json) {
    privacyPolicyUrl = json['privacyPolicyUrl'];
    termConditionsUrl = json['termConditionsUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['privacyPolicyUrl'] = this.privacyPolicyUrl;
    data['termConditionsUrl'] = this.termConditionsUrl;
    return data;
  }
}
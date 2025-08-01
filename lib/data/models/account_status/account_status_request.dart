class AccountStatusRequest {
  int type;

  AccountStatusRequest({required this.type});

  AccountStatusRequest.fromJson(Map<String, dynamic> json)
      : type = json['type'];

  Map<String, dynamic> toJson() {
    return {
      'type': type,
    };
  }
}

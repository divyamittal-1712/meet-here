class ChatResponse {
  bool? canSendCustomMessage;
  List<ChatHistory>? chatHistory;

  ChatResponse({this.canSendCustomMessage, this.chatHistory});

  ChatResponse.fromJson(Map<String, dynamic> json) {
    canSendCustomMessage = json['can_send_custom_message'];
    if (json['chat_history'] != null) {
      chatHistory = <ChatHistory>[];
      json['chat_history'].forEach((v) {
        chatHistory!.add(new ChatHistory.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['can_send_custom_message'] = this.canSendCustomMessage;
    if (this.chatHistory != null) {
      data['chat_history'] = this.chatHistory!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ChatHistory {
  int? id;
  int? venueId;
  int? senderUserId;
  int? receiverUserId;
  String? message;
  Null interactionPromptId;
  String? createdAt;
  String?senderProfileImage;
  ChatHistory(
      {this.id,
      this.venueId,
      this.senderUserId,
      this.receiverUserId,
      this.message,
      this.interactionPromptId,
        this.senderProfileImage,
      this.createdAt});

  ChatHistory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    venueId = json['venue_id'];
    senderUserId = json['sender_user_id'];
    receiverUserId = json['receiver_user_id'];
    message = json['message'];
    interactionPromptId = json['interaction_prompt_id'];
    createdAt = json['created_at'];
    senderProfileImage=json['sender_user_profile'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['venue_id'] = this.venueId;
    data['sender_user_id'] = this.senderUserId;
    data['receiver_user_id'] = this.receiverUserId;
    data['message'] = this.message;
    data['interaction_prompt_id'] = this.interactionPromptId;
    data['created_at'] = this.createdAt;
    data['sender_user_profile']=this.senderProfileImage;
    return data;
  }
}

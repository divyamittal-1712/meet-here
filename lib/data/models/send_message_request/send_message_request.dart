class SendMessageRequest {
  final int venueId;
  final int toUserId;
  final String message;
  final int interactionPromptId;
  final bool isCustomMessage;

  SendMessageRequest({
    required this.venueId,
    required this.toUserId,
    required this.message,
    required this.interactionPromptId,
    required this.isCustomMessage,
  });

  factory SendMessageRequest.fromJson(Map<String, dynamic> json) {
    return SendMessageRequest(
      venueId: json['venue_id'],
      toUserId: json['to_user_id'],
      message: json['message'],
      interactionPromptId: json['interaction_prompt_id'],
      isCustomMessage: json['is_custom_message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'venue_id': venueId,
      'to_user_id': toUserId,
      'message': message,
      'interaction_prompt_id': interactionPromptId,
      'is_custom_message': isCustomMessage,
    };
  }
}

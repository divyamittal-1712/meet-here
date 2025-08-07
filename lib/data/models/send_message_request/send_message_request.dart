class SendMessageRequest {
  final int venueId;
  final int toUserId;
  final String message;
  final int? interactionPromptId;
  final bool isCustomMessage;
  SendMessageRequest({
    required this.venueId,
    required this.toUserId,
    required this.message,
    this.interactionPromptId,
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
    final Map<String, dynamic> json = {
      'venue_id': venueId,
      'to_user_id': toUserId,
      'message': message,
      'is_custom_message': isCustomMessage,
    };

    // ✅ CRITICAL FIX: Only include interaction_prompt_id if it's not null and not a custom message
    if (interactionPromptId != null && !isCustomMessage) {
      json['interaction_prompt_id'] = interactionPromptId;
    }

    return json;
  }


}

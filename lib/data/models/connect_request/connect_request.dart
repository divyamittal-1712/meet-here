class ConnectRequest {
  final int venueId;
  final int toUserId;
  final int swipe; // 1 for right (accept), 2 for left (reject)
  final int interactionPromptId;

  ConnectRequest({
    required this.venueId,
    required this.toUserId,
    required this.swipe,
    required this.interactionPromptId,
  });

  Map<String, dynamic> toJson() {
    return {
      'venue_id': venueId,
      'to_user_id': toUserId,
      'swipe': swipe,
      'interaction_prompt_id': interactionPromptId,
    };
  }

  factory ConnectRequest.fromJson(Map<String, dynamic> json) {
    return ConnectRequest(
      venueId: json['venue_id'] ?? 0,
      toUserId: json['to_user_id'] ?? 0,
      swipe: json['swipe'] ?? 1,
      interactionPromptId: json['interaction_prompt_id'] ?? 0,
    );
  }

  @override
  String toString() {
    return 'ConnectRequest(venueId: $venueId, toUserId: $toUserId, swipe: $swipe, interactionPromptId: $interactionPromptId)';
  }
}
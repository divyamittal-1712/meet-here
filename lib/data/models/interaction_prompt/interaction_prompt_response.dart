class InteractionPromptResponse {
  List<InteractionPrompts>? interactionPrompts;

  InteractionPromptResponse({this.interactionPrompts});

  InteractionPromptResponse.fromJson(Map<String, dynamic> json) {
    if (json['interaction_prompts'] != null) {
      interactionPrompts = <InteractionPrompts>[];
      json['interaction_prompts'].forEach((v) {
        interactionPrompts!.add(new InteractionPrompts.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.interactionPrompts != null) {
      data['interaction_prompts'] =
          this.interactionPrompts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class InteractionPrompts {
  int? id;
  String? messageText;

  InteractionPrompts({this.id, this.messageText});

  InteractionPrompts.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    messageText = json['message_text'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['message_text'] = this.messageText;
    return data;
  }
}

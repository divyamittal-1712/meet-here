class PromptResponse {
  List<Prompts>? prompts;

  PromptResponse({this.prompts});

  PromptResponse.fromJson(Map<String, dynamic> json) {
    if (json['prompts'] != null) {
      prompts = <Prompts>[];
      json['prompts'].forEach((v) {
        prompts!.add(new Prompts.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.prompts != null) {
      data['prompts'] = this.prompts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Prompts {
  int? id;
  String? categoryName;

  Prompts({this.id, this.categoryName});

  Prompts.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    categoryName = json['category_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['category_name'] = this.categoryName;
    return data;
  }
}

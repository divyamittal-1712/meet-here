import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/ui/user_profiles/navigator/user_profile_navigator.dart';

class UserProfileViewModel extends BaseViewModel<UserProfileNavigator> {
  final List<Map<String, String>> cards = [
    {
      "image": "assets/images/intro_1.png",
      "name": "Alice",
      "location": "New York",
      "dec": "For Business"
    },
    {
      "image": "assets/images/intro_2.png",
      "name": "Bob",
      "location": "California",
      "dec": "For Business"
    },
    {
      "image": "assets/images/intro_3.png",
      "name": "Charlie",
      "location": "Texas",
      "dec": "For Business"
    },
    {
      "image": "assets/images/intro_3.png",
      "name": "Charlie123",
      "location": "Texas",
      "dec": "For Business"
    },
  ];

  void removeCard(int index) {
    if (index >= 0 && index < cards.length) {
      cards.removeAt(index);
      notifyListeners();
    }
  }

  void skipCard(int index) {
    if (index >= 0 && index < cards.length) {
      final skipped = Map<String, String>.from(cards[index]);
      cards.removeAt(index);
      cards.add(skipped);
      notifyListeners();
    }
  }

  void addCardToEnd(Map<String, String> card) {
    cards.add(card);
    notifyListeners();
  }
}

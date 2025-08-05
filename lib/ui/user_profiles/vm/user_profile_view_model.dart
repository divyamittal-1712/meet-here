import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/ui/user_profiles/navigator/user_profile_navigator.dart';

import '../../../data/models/start_connection/start_user_connection_response.dart';
import '../../../data/network/api_response.dart';

class UserProfileViewModel extends BaseViewModel<UserProfileNavigator> {
  int? venueId;
  List<CheckedInUsers> checkInUser = [];
  // final List<Map<String, String>> cards = [
  //   {
  //     "image": "assets/images/intro_1.png",
  //     "name": "Alice",
  //     "location": "New York",
  //     "dec": "For Business"
  //   },
  //   {
  //     "image": "assets/images/intro_2.png",
  //     "name": "Bob",
  //     "location": "California",
  //     "dec": "For Business"
  //   },
  //   {
  //     "image": "assets/images/intro_3.png",
  //     "name": "Charlie",
  //     "location": "Texas",
  //     "dec": "For Business"
  //   },
  //   {
  //     "image": "assets/images/intro_3.png",
  //     "name": "Charlie123",
  //     "location": "Texas",
  //     "dec": "For Business"
  //   },
  // ];

  void removeCard(int index) {
    if (index >= 0 && index < checkInUser.length) {
      checkInUser.removeAt(index);
      notifyListeners();
    }
  }

  void skipCard(int index) {
    if (index >= 0 && index < checkInUser.length) {
      final skipped = checkInUser[index];
      checkInUser.removeAt(index);
      checkInUser.add(skipped);
      notifyListeners();
    }
  }

  void addCardToEnd(CheckedInUsers card) {
    checkInUser.add(card);
    notifyListeners();
  }
  ApiResponse<StartUserConnectionResponse> startConnectionResponse = ApiResponse.stopped();


  Future<void> callStartConnection() async {
    _setStartConnectionResponse(ApiResponse.loading());
    notifyListeners();
    webApi
        .startConnection(queryData: {"venue_id":venueId})
        .then((value) => onStartConnectionSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }
  _setStartConnectionResponse(ApiResponse<StartUserConnectionResponse> response) {
    startConnectionResponse = response;
    notifyListeners();
  }

  onStartConnectionSuccess(StartUserConnectionResponse response) async {
    checkInUser = response.checkedInUsers ?? [];
    _setStartConnectionResponse(ApiResponse.completed(response));

  }

  onError(String message) {
    _setStartConnectionResponse(ApiResponse.error(message));
    getNavigator().onError(message);
    notifyListeners();
  }
}

import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/data/models/venue_details/venue_detail_response.dart';
import 'package:base_flutter/ui/venue_details/navigator/venue_detail_navigator.dart';

import '../../../data/models/start_connection/start_user_connection_response.dart';
import '../../../data/models/user_check_in_out/user_check_in_out_request.dart';
import '../../../data/network/api_response.dart';

class VenueDetailViewModel extends BaseViewModel<VenueDetailNavigator> {
  VenueDetail? venueDetail;
  int? venueId;
  bool isLoading = false;
  ApiResponse<VenueDetailResponse> dashboardResponse = ApiResponse.stopped();
  ApiResponse<String> userCheckInOutResponse = ApiResponse.stopped();

  Future<void> callVenueDetailApi() async {
    _setVenueDetailResponse(ApiResponse.loading());
    isLoading = true;
    notifyListeners();
    webApi
        .getVenueDetails(queryData: {"venue_id": venueId})
        .then((value) => onVenueDetailSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }

  _setVenueDetailResponse(ApiResponse<VenueDetailResponse> response) {
    dashboardResponse = response;
    notifyListeners();
  }

  onVenueDetailSuccess(VenueDetailResponse response) async {
    isLoading = false;
    venueDetail = response.venueDetail;
    print("viewDetail $venueDetail");
    _setVenueDetailResponse(ApiResponse.completed(response));
  }

  Future<void> callUserCheckInOut() async {
    _setCheckInOutResponse(ApiResponse.loading());
    isLoading = true;
    notifyListeners();
    webApi
        .userCheckInOut(UserCheckInOutRequest(venueId: venueId, type: 1))
        .then((value) => onCheckInOutSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }
  _setCheckInOutResponse(ApiResponse<String> response) {
    userCheckInOutResponse = response;
    notifyListeners();
  }

  onCheckInOutSuccess(String response) async {
    _setCheckInOutResponse(ApiResponse.completed(response));
    getNavigator().navigateToPage();
  }


  onError(String message) {
    _setVenueDetailResponse(ApiResponse.error(message));
    getNavigator().onError(message);
    notifyListeners();
  }
}

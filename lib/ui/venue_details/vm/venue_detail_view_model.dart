import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/data/models/venue_details/venue_detail_response.dart';
import 'package:base_flutter/ui/venue_details/navigator/venue_detail_navigator.dart';

import '../../../data/models/start_connection/start_user_connection_response.dart';
import '../../../data/models/user_check_in_out/user_check_in_out_request.dart';
import '../../../data/network/api_response.dart';

class VenueDetailViewModel extends BaseViewModel<VenueDetailNavigator> {
  VenueDetail? venueDetail;
  bool? userCheckedIn;
  String? venueId;
  bool isLoading = false;
  ApiResponse<VenueDetailResponse> detailResponse = ApiResponse.stopped();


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
    detailResponse = response;
    notifyListeners();
  }

  onVenueDetailSuccess(VenueDetailResponse response) async {
    isLoading = false;
    venueDetail = response.venueDetail;
    userCheckedIn = response.userCheckedIn;
    _setVenueDetailResponse(ApiResponse.completed(response));
  }

  onError(String message) {
    _setVenueDetailResponse(ApiResponse.error(message));
    getNavigator().onError(message);
    notifyListeners();
  }
}

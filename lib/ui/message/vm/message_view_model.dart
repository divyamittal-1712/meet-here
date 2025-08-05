import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/data/models/accept_reject_message_request/accept_reject_message.dart';
import 'package:base_flutter/data/models/request_response/request_response.dart';
import 'package:base_flutter/data/network/api_response.dart';
import 'package:base_flutter/ui/message/navigator/message_navigator.dart';

class MessageViewModel extends BaseViewModel<MessageNavigator> {
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  List<Requests> requestData = [];

  ApiResponse<RequestResponse> requestResponse = ApiResponse.stopped();

  Future<void> callGetConnectionRequests({Map<String, dynamic>? queryData}) async {
    _isLoading = true;
    _setRequestResponse(ApiResponse.loading());

    try {
      final response = await webApi.getConnectionRequests(queryData: queryData);
      print("Connection requests data is: $response");

      onConnectionRequestsSuccess(response);
    } catch (e) {
      print("Error in callGetConnectionRequests: $e");
      _isLoading = false;
      _setRequestResponse(ApiResponse.error(e.toString()));

      // Only show error if navigator is available and context is still valid
      try {
        getNavigator().onError(e.toString());
      } catch (navigatorError) {
        print("Navigator error (widget may be unmounted): $navigatorError");
      }
    }
  }

  _setRequestResponse(ApiResponse<RequestResponse> response) {
    requestResponse = response;
    notifyListeners();
  }

  onConnectionRequestsSuccess(RequestResponse response) async {
    _setRequestResponse(ApiResponse.completed(response));
    requestData = response.requests ?? [];
    _isLoading = false;
    notifyListeners();
  }

  onConnectionRequestsError(String message) {
    _isLoading = false;
    _setRequestResponse(ApiResponse.error(message));

    try {
      getNavigator().onError(message);
    } catch (e) {
      print("Navigator error (widget may be unmounted): $e");
    }
  }

  // Accept connection request
  Future<void> acceptRequest(int requestId, int venueId) async {
    try {
      final request = AcceptRejectRequest(
        requestId: requestId,
        venueId: venueId,
        action: 1, // 1 for accept
      );

      final response = await webApi.acceptRejectRequest(request);
      print("Request accepted: $response");

      // Update local data - find the request and update its status
      final requestIndex = requestData.indexWhere((req) => req.id == requestId);
      if (requestIndex != -1) {
        requestData[requestIndex].status = 1; // Set to accepted
        notifyListeners();
      }

      // Show success message via navigator
      try {
        getNavigator().showSuccess("Request accepted successfully");
      } catch (e) {
        print("Navigator error (widget may be unmounted): $e");
      }

    } catch (e) {
      print("Error accepting request: $e");
      try {
        getNavigator().onError("Failed to accept request: ${e.toString()}");
      } catch (navigatorError) {
        print("Navigator error (widget may be unmounted): $navigatorError");
      }
    }
  }

  // Reject connection request
  Future<void> rejectRequest(int requestId, int venueId) async {
    try {
      final request = AcceptRejectRequest(
        requestId: requestId,
        venueId: venueId,
        action: 2, // 2 for reject
      );

      final response = await webApi.acceptRejectRequest(request);
      print("Request rejected: $response");

      // Update local data - find the request and update its status
      final requestIndex = requestData.indexWhere((req) => req.id == requestId);
      if (requestIndex != -1) {
        requestData[requestIndex].status = 2; // Set to rejected/cancelled
        notifyListeners();
      }

      // Show success message via navigator
      try {
        getNavigator().showSuccess("Request rejected successfully");
      } catch (e) {
        print("Navigator error (widget may be unmounted): $e");
      }

    } catch (e) {
      print("Error rejecting request: $e");
      try {
        getNavigator().onError("Failed to reject request: ${e.toString()}");
      } catch (navigatorError) {
        print("Navigator error (widget may be unmounted): $navigatorError");
      }
    }
  }
}
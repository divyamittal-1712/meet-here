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
    _setRequestResponse(ApiResponse.loading());

    try {
      final response = await webApi.getConnectionRequests(queryData: queryData);
      print("Connection requests data is: $response");
      print("Response requests length: ${response.requests?.length}");
      onConnectionRequestsSuccess(response);
    } catch (e) {
      _setRequestResponse(ApiResponse.error(e.toString()));
      getNavigator().onError(e.toString());
    }
  }

  _setRequestResponse(ApiResponse<RequestResponse> response) {
    requestResponse = response;
    notifyListeners();
  }

  onConnectionRequestsSuccess(RequestResponse response) async {
    print("=== onConnectionRequestsSuccess called ===");
    print("Response total interactions: ${response.totalInteractions}");
    print("Response requests: ${response.requests}");
    print("Response requests length: ${response.requests?.length}");
    _setRequestResponse(ApiResponse.completed(response));
    requestData = response.requests ?? [];
    _isLoading = false;
    print("After setting requestData length: ${requestData.length}");
    print("requestData: $requestData");
    print("isLoading after success: $_isLoading");
    notifyListeners();
  }

  onConnectionRequestsError(String message) {
    _isLoading = false;
    _setRequestResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }
  Future<void> acceptRequest(int requestId,int venueId)async{
    try{
      final request=AcceptRejectRequest(
        requestId: requestId,
        venueId: venueId,
        action: 1,
      );
      final response=await webApi.acceptRejectRequest(request);
      print("Request Accepted: $response");
      final requestIndex=requestData.indexWhere((req)=>req.id==requestId);
      if(requestIndex!=-1){
        requestData[requestIndex].status = 1; // Set to accepted
        notifyListeners();
      }
      getNavigator().showSuccess("Request accepted successfully");
    }catch (e) {
      print("Error accepting request: $e");
      getNavigator().onError("Failed to accept request: ${e.toString()}");
    }
  }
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
      getNavigator().showSuccess("Request rejected successfully");

    } catch (e) {
      print("Error rejecting request: $e");
      getNavigator().onError("Failed to reject request: ${e.toString()}");
    }
  }
}
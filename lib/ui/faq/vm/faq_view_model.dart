import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/data/models/faq/faq_response.dart';
import 'package:base_flutter/data/network/api_response.dart';
import 'package:base_flutter/helpers/device_type.dart';
import 'package:base_flutter/ui/faq/navigator/faq_navigator.dart';

class FaqViewModel extends BaseViewModel<FAQNavigator> {
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  List<Faq> faqData=[];

  ApiResponse<FaqResponse> faqResponse = ApiResponse.stopped();


  Future<void> callGetFaq() async {
    String? deviceType = await getDeviceType();
    print("deviceType: $deviceType");

    _setFaqResponse(ApiResponse.loading());

    try {
      final response = await webApi.getFaq();
      print("Faq data is: $response");

      // ✅ Call the success handler
      onFaqSuccess(response);
    } catch (e) {
      _setFaqResponse(ApiResponse.error(e.toString()));
      getNavigator().onError(e.toString());
    }
  }

  _setFaqResponse(ApiResponse<FaqResponse> response) {
    faqResponse = response;
    notifyListeners();
  }

  onFaqSuccess(FaqResponse response) async {
    _setFaqResponse(ApiResponse.completed(response));
    faqData = response.faq ?? [];
    _isLoading=false;
    notifyListeners();
  }

  onLoginError(String message) {
    _isLoading = false;
    _setFaqResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }
}

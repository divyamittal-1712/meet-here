import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/data/models/prompt/prompt_response.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_request.dart';
import 'package:base_flutter/helpers/device_type.dart';
import 'package:base_flutter/ui/complete_profile/navigator/complete_profile_navigator.dart';
import 'package:image_picker/image_picker.dart';
import '../../../data/network/api_response.dart';

class CompleteProfileViewModel extends BaseViewModel<CompleteProfileNavigator> {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController shortBioController = TextEditingController();
  final TextEditingController kycFileNameController =
      TextEditingController(); // ✅ New controller
  final TextEditingController selectedConnectionImageController=TextEditingController();

  String firstName = '';
  String lastName = '';
  String age = '';
  String shortBio = '';
  String gender = '';
  List<Prompts> promptList = [];
  int promtCatId = 0;

  PlatformFile? selectedKycFile; // ✅ Selected file
  PlatformFile? selectedImage;
  String selectedKycFileName = '';
  String selectedConnectionImageName='';

  ApiResponse<PromptResponse> promptResponse = ApiResponse.stopped();
  ApiResponse<String> postProfileResponse = ApiResponse.stopped();

  void updateFirstName(String value) {
    firstName = value;
  }

  void updateLastName(String value) {
    lastName = value;
  }

  void updateAge(String value) {
    age = value;
  }

  void updateShortBio(String value) {
    shortBio = value;
  }

  Future<void> pickKycFileFromImageSource(ImageSource source) async {
    try {
      final picker = ImagePicker();
      final XFile? pickedFile = await picker.pickImage(source: source);

      if (pickedFile != null) {
        final file = File(pickedFile.path);
        selectedKycFile = PlatformFile(
          name: pickedFile.name,
          size: await file.length(),
          path: pickedFile.path,
          bytes: await file.readAsBytes(),
        );
        selectedKycFileName = pickedFile.name;
        kycFileNameController.text = selectedKycFileName;
        notifyListeners();
      } else {
        debugPrint("User cancelled image selection");
      }
    } catch (e, stackTrace) {
      debugPrint("Image picking failed: $e\n$stackTrace");
      getNavigator().onError("Image selection failed. Please try again.");
    }
  }
  Future<void> pickConnectionImageFromImageSource(ImageSource source) async {
    try {
      final picker = ImagePicker();
      final XFile? pickedFile = await picker.pickImage(source: source);

      if (pickedFile != null) {
        final file = File(pickedFile.path);
        selectedImage = PlatformFile(
          name: pickedFile.name,
          size: await file.length(),
          path: pickedFile.path,
          bytes: await file.readAsBytes(),
        );
        selectedConnectionImageName = pickedFile.name;
        selectedConnectionImageController.text = selectedConnectionImageName;
        notifyListeners();
      } else {
        debugPrint("User cancelled image selection");
      }
    } catch (e, stackTrace) {
      debugPrint("Image picking failed: $e\n$stackTrace");
      getNavigator().onError("Image selection failed. Please try again.");
    }
  }

  Future<void> callAddUserProfileApi() async {
    _setProfileResponse(ApiResponse.loading());

    webApi
        .addUserProfile(UserProfileRequest(
            firstName: firstName,
            lastName: lastName,
            age: age,
            gender: gender,
            promtCat: promtCatId,
            shortBio: shortBio,
            kycFile: selectedKycFile?.name ?? "",
            profileImage:
                "https://grounded-connections.s3.amazonaws.com/uploads/1/profile_pictures/profile_6867be4aefdb5.jpeg"))
        .then((value) => onProfileSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }

  void updateGender(String value) {
    gender = value.toLowerCase();
  }

  void _setProfileResponse(ApiResponse<String> response) {
    postProfileResponse = response;
    notifyListeners();
  }

  void onProfileSuccess(String response) async {
    _setProfileResponse(ApiResponse.completed(response));
    getNavigator().navigateToScreen();
  }

  void onError(String message) {
    _isLoading = false;
    _setProfileResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }

  Future<void> callGetPrompts() async {
    String? deviceType = await getDeviceType();
    print("deviceType: $deviceType");

    _setPromptResponse(ApiResponse.loading());

    try {
      final response = await webApi.getPrompts();
      onPromptSuccess(response);
    } catch (e) {
      _setPromptResponse(ApiResponse.error(e.toString()));
      getNavigator().onError(e.toString());
    }
  }

  void _setPromptResponse(ApiResponse<PromptResponse> response) {
    promptResponse = response;
    notifyListeners();
  }

  void onPromptSuccess(PromptResponse response) async {
    _setPromptResponse(ApiResponse.completed(response));
    promptList = response.prompts ?? [];
    _isLoading = false;
    notifyListeners();
  }

  void onPromptError(String message) {
    _isLoading = false;
    _setPromptResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }
}

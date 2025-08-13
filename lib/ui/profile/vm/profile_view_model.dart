import 'dart:io';

import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/data/models/userProfile/upload_image.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_response.dart';
import 'package:base_flutter/helpers/mixin/auth_mixin.dart';
import 'package:base_flutter/helpers/s3_file_upload.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/network/api_response.dart';
import '../navigator/profile_navigator.dart';

class ProfileViewModel extends BaseViewModel<ProfileNavigator> with AuthMixin {
  // Loading states
  bool _isLoading = false;
  bool _isUploadingImage = false;

  // bool _isLoggingOut = false;

  // Getters for loading states
  bool get isLoading => _isLoading;

  bool get isUploadingImage => _isUploadingImage;

  // bool get isLoggingOut => _isLoggingOut;

  // Profile data
  String firstName = '';
  String lastName = '';
  int age = 0;
  String profileImage = '';
  String kycFile = '';
  String promptName = '';
  String shortBio = '';
  String gender = '';
  String phoneNumber = '';
  String selectedKycFileName = '';
  PlatformFile? selectedKycFile;

  ApiResponse<UserProfileResponse> postProfileResponse = ApiResponse.stopped();
  ApiResponse<UploadProfileResponse> postProfileImageResponse = ApiResponse.stopped();
  UserProfileResponse? userProfileResponseDetails;

  // Get User Profile API with loading
  Future<void> callGetUserProfileApi() async {
    _setLoading(true);
    _setProfileResponse(ApiResponse.loading());

    try {
      final response = await webApi.getUserProfile();
      onProfileSuccess(response);
    } catch (error) {
      onError(error.toString());
    }
  }

  _setProfileResponse(ApiResponse<UserProfileResponse> response) {
    postProfileResponse = response;
    notifyListeners();
  }

  onProfileSuccess(UserProfileResponse response) async {
    _setProfileResponse(ApiResponse.completed(response));
    userProfileResponseDetails = response;
    firstName = response.firstName ?? "";
    lastName = response.lastName ?? "";
    age = response.age ?? 0;
    shortBio = response.shortBio ?? "";
    kycFile = response.kycFile ?? "";
    profileImage = response.profileImage ?? "";
    promptName = response.promtName ?? "";
    gender = response.gender ?? "";
    phoneNumber = response.phoneNumber ?? "";
    promptName = response.promtName ?? "";
    saveMobileNumber(response.phoneNumber ?? "");
    saveProfileImage(response.profileImage ?? "");
    _setLoading(false); // Reset loading state on success
  }

  void onError(String message) {
    _setProfileResponse(ApiResponse.error(message));
    _setLoading(false); // Reset loading state on error
    _setImageUploading(false); // Reset image upload state on error
    // _setLoggingOut(false); // Reset logout state on error
    _setProfileUpdateResponse(ApiResponse.error(message));
    getNavigator().onError(message);
  }


  // Helper methods to manage loading states
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setImageUploading(bool uploading) {
    _isUploadingImage = uploading;
    notifyListeners();
  }

  // void _setLoggingOut(bool loggingOut) {
  //   _isLoggingOut = loggingOut;
  //   notifyListeners();
  // }

  // Clean up method
  @override
  void dispose() {
    // Clean up any resources
    super.dispose();
  }

  // Reset all loading states (useful for error recovery)
  void resetLoadingStates() {
    _isLoading = false;
    _isUploadingImage = false;
    // _isLoggingOut = false;
    notifyListeners();
  }

  // Check if any operation is in progress
  bool get isAnyOperationInProgress =>
      _isLoading || _isUploadingImage /*|| _isLoggingOut*/;

  Future<void> callProfileUpdate(String imageUrl) async {
    _setProfileUpdateResponse(ApiResponse.loading());

    webApi
        .uploadProfileImage(UploadProfileRequest(
          profileImage: imageUrl,
        ))
        .then((value) => onProfileImageSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }

  void _setProfileUpdateResponse(ApiResponse<UploadProfileResponse> response) {
    postProfileImageResponse = response;
    notifyListeners();
  }

  void onProfileImageSuccess(UploadProfileResponse response) async {
    _setProfileUpdateResponse(ApiResponse.completed(response));
    saveProfileImage(response.updatedProfile ?? "");

  }
}

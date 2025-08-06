import 'dart:convert';
import 'dart:io';

import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_response.dart';
import 'package:base_flutter/data/network/api_end_points.dart';
import 'package:base_flutter/helpers/mixin/auth_mixin.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/network/api_response.dart';
import '../navigator/profile_navigator.dart';
import 'package:http/http.dart' as http;

class ProfileViewModel extends BaseViewModel<ProfileNavigator> with AuthMixin {
  // Loading states
  bool _isLoading = false;
  bool _isUploadingImage = false;
  bool _isLoggingOut = false;

  // Getters for loading states
  bool get isLoading => _isLoading;
  bool get isUploadingImage => _isUploadingImage;
  bool get isLoggingOut => _isLoggingOut;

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

    _setLoading(false); // Reset loading state on success
  }

  onError(String message) {
    _setProfileResponse(ApiResponse.error(message));
    _setLoading(false); // Reset loading state on error
    _setImageUploading(false); // Reset image upload state on error
    _setLoggingOut(false); // Reset logout state on error
    getNavigator().onError(message);
  }

  // Logout API with loading
  Future<void> callLogoutApi() async {
    _setLoggingOut(true);

    try {
      final message = await webApi.logout();
      await clearToken();

      _setLoggingOut(false); // Reset before navigation
      getNavigator().onLogoutSuccess(message);
      getNavigator().navigateToLogin();
    } catch (e) {
      _setLoggingOut(false); // Reset on error
      getNavigator().onError("Logout failed. Please try again.");
    }
  }

  // Upload Profile Image with loading
  Future<void> pickAndUploadProfileImage(ImageSource source) async {
    _setImageUploading(true);

    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(
        source: source,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        // Upload to server (implement this based on your API)
        await _uploadImageToServer(File(pickedFile.path));

        // Update local profile image path
        profileImage = pickedFile.path;
        notifyListeners();

        getNavigator().onImageUpdate("Profile image updated successfully");
      }

    } catch (e) {
      getNavigator().onError("Failed to upload image: ${e.toString()}");
    } finally {
      _setImageUploading(false);
    }
  }

  // Upload KYC file with loading
  Future<void> pickKycFile() async {
    _setLoading(true);

    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );

      if (result != null) {
        selectedKycFile = result.files.first;
        selectedKycFileName = selectedKycFile!.name;

        // Upload KYC file to server if needed
        // await _uploadKycToServer(selectedKycFile!);

        notifyListeners();
        getNavigator().onImageUpdate("KYC file selected successfully");
      }

    } catch (e) {
      getNavigator().onError("Failed to select KYC file: ${e.toString()}");
    } finally {
      _setLoading(false);
    }
  }

  // Helper method to upload image to server
  Future<void> _uploadImageToServer(File imageFile) async {
    try {
      // For now, simulate upload delay
      await Future.delayed(Duration(seconds: 2));

    } catch (e) {
      throw Exception('Upload failed: $e');
    }
  }

  // Refresh profile data
  Future<void> refreshProfile() async {
    await callGetUserProfileApi();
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

  void _setLoggingOut(bool loggingOut) {
    _isLoggingOut = loggingOut;
    notifyListeners();
  }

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
    _isLoggingOut = false;
    notifyListeners();
  }

  // Check if any operation is in progress
  bool get isAnyOperationInProgress => _isLoading || _isUploadingImage || _isLoggingOut;
}
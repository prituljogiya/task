import '../core/network/api_client.dart';
import '../models/login_model.dart';
import '../models/user_profile_model.dart';
import 'base_repository.dart';

abstract class AuthRepository {
  Future<LoginModel> login(Map<String, dynamic> requestBody);
  Future<UserProfileModel> getProfile(String accessToken);
}

class AuthRepositoryImpl extends BaseRepository implements AuthRepository {
  AuthRepositoryImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<LoginModel> login(Map<String, dynamic> requestBody) async {
    var responseModel = LoginModel.getDefaultModel();
    try {
      final json = await _apiClient.post(
        '/auth/login',
        data: requestBody,
      );
      responseModel = LoginModel.fromJson(json);
      return responseModel;
    } catch (e) {
      responseModel.message = mapErrorMessage(e);
      responseModel.code = mapErrorCode(e);
      return responseModel;
    }
  }

  @override
  Future<UserProfileModel> getProfile(String accessToken) async {
    var responseModel = UserProfileModel.getDefaultModel();
    try {
      final json = await _apiClient.get(
        '/auth/me',
        headers: <String, String>{'Authorization': 'Bearer $accessToken'},
      );
      responseModel = UserProfileModel.fromJson(json);
      return responseModel;
    } catch (e) {
      responseModel.message = mapErrorMessage(e);
      responseModel.code = mapErrorCode(e);
      return responseModel;
    }
  }
}

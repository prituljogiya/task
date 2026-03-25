import 'package:get_storage/get_storage.dart';

class SessionService {
  SessionService(this._storage);

  final GetStorage _storage;

  static const String _isLoggedInKey = 'isLoggedIn';
  static const String _userEmailKey = 'userEmail';
  static const String _accessTokenKey = 'accessToken';

  bool get isLoggedIn => _storage.read(_isLoggedInKey) ?? false;

  String? get userEmail => _storage.read(_userEmailKey);
  String? get accessToken => _storage.read(_accessTokenKey);

  Future<void> persistLogin({
    required String email,
    required String accessToken,
  }) async {
    await _storage.write(_isLoggedInKey, true);
    await _storage.write(_userEmailKey, email);
    await _storage.write(_accessTokenKey, accessToken);
  }

  Future<void> clearSession() async {
    await _storage.remove(_isLoggedInKey);
    await _storage.remove(_userEmailKey);
    await _storage.remove(_accessTokenKey);
  }
}

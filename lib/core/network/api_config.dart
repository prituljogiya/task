/// Central place for network configuration.
///
/// Keeping base URL and common Dio options here makes it consistent across
/// all API calls and easy to change per environment.
abstract final class ApiConfig {
  static const String baseUrl = 'https://dummyjson.com';

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  static const Map<String, String> defaultHeaders = <String, String>{
    'Content-Type': 'application/json',
  };
}


import '../core/network/api_exception.dart';
import '../core/app_constants.dart';

abstract class BaseRepository {
  String mapErrorMessage(Object error) {
    if (error is ApiException) return error.message;
    return AppStrings.genericError;
  }

  String mapErrorCode(Object error) {
    if (error is ApiException && error.statusCode != null) {
      return error.statusCode.toString();
    }
    return '';
  }
}

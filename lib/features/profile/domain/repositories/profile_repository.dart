import '../../../../services/api/api_response_model.dart';
import '../../../../services/api/multipart_helper.dart';

abstract class ProfileRepository {
  Future<ApiResponseModel> updateProfile({
    required Map<String, String> body,
    required List<MultipartFileItem> files,
  });
}
